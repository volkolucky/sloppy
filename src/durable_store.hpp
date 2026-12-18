#pragma once
 
#include <cstdio>
#include <filesystem>
#include <fstream>
#include <functional>
#include <map>
#include <stdexcept>
#include <string>
#include <rapidjson/document.h>
#include <rapidjson/stringbuffer.h>
#include <rapidjson/writer.h>
#ifdef _WIN32
#include <windows.h>
#include <io.h>
#else
#include <fcntl.h>
#include <unistd.h>
#endif

namespace durable_store {
namespace fs=std::filesystem;
using Changes=std::map<std::string,std::string>;
using Hook=std::function<void(const std::string&)>;
inline void directory_sync(const fs::path &path) {
#ifndef _WIN32
    int fd=::open(path.c_str(),O_RDONLY|O_DIRECTORY);
    if(fd<0) throw std::runtime_error("cannot open save directory for sync");
    int result=::fsync(fd);::close(fd);
    if(result) throw std::runtime_error("cannot sync save directory");
#else
    (void)path;
#endif
}
inline void replace(const fs::path &path,const std::string &data) {
    auto tmp=path;tmp+=".transaction-tmp";
#ifdef _WIN32
    FILE *file=_wfopen(tmp.c_str(),L"wb");
#else
    FILE *file=::fopen(tmp.c_str(),"wb");
#endif
    if(!file)throw std::runtime_error("cannot open transaction temporary file");
    bool ok=::fwrite(data.data(),1,data.size(),file)==data.size()&&::fflush(file)==0;
#ifdef _WIN32
    if(_commit(_fileno(file)))ok=false;
#else
    if(::fsync(fileno(file)))ok=false;
#endif
    if(::fclose(file))ok=false;
    if(!ok)throw std::runtime_error("cannot flush transaction file");
#ifdef _WIN32
    if(!MoveFileExW(tmp.c_str(),path.c_str(),MOVEFILE_REPLACE_EXISTING|MOVEFILE_WRITE_THROUGH))
        throw std::runtime_error("cannot replace transaction file");
#else
    fs::rename(tmp,path);
#endif
    directory_sync(path.parent_path());
}
inline bool valid_name(const std::string &name) {
    if(name.empty()||name.size()>128||name=="."||name==".."||name.find(".transaction")!=std::string::npos)return false;
    for(unsigned char c:name)if(!((c>='a'&&c<='z')||(c>='A'&&c<='Z')||(c>='0'&&c<='9')||c=='_'||c=='-'||c=='.'))return false;
    return true;
}
class Store {
    fs::path root;
    Hook hook;
    fs::path journal() const{return root/".transaction.json";}
    void checkpoint(const std::string &stage) {if(hook)hook(stage);}
    void apply(const Changes &changes) {
        for(const auto &entry:changes) {replace(root/entry.first,entry.second);checkpoint("applied:"+entry.first);}
        fs::remove(journal());directory_sync(root);checkpoint("complete");
    }
public:
    explicit Store(fs::path directory,Hook callback={}):root(std::move(directory)),hook(std::move(callback)){}
    bool pending() const{return fs::exists(journal());}
    void commit(const Changes &changes) {
        if(pending())throw std::runtime_error("pending save transaction requires restart/recovery");
        if(changes.empty()||changes.size()>8)throw std::runtime_error("invalid transaction file count");
        rapidjson::StringBuffer buffer;rapidjson::Writer<rapidjson::StringBuffer> w(buffer);
        w.StartObject();w.Key("version");w.Int(1);w.Key("files");w.StartArray();
        for(const auto &entry:changes) {
            if(!valid_name(entry.first)||entry.second.size()>32*1024*1024)throw std::runtime_error("invalid transaction entry");
            w.StartObject();w.Key("name");w.String(entry.first.c_str());w.Key("data");w.String(entry.second.data(),static_cast<rapidjson::SizeType>(entry.second.size()));w.EndObject();
        }
        w.EndArray();w.EndObject();fs::create_directories(root);checkpoint("before_journal");
        replace(journal(),std::string(buffer.GetString(),buffer.GetSize()));checkpoint("journal_committed");
        apply(changes);
    }
    bool recover() {
        if(!pending())return false;
        if(fs::file_size(journal())>128*1024*1024)throw std::runtime_error("transaction journal too large; preserved");
        std::ifstream input(journal(),std::ios::binary);if(!input)throw std::runtime_error("cannot read transaction journal");
        std::string raw((std::istreambuf_iterator<char>(input)),{});
        rapidjson::Document d;d.Parse(raw.data(),raw.size());
        if(d.HasParseError()||!d.IsObject()||!d.HasMember("version")||!d["version"].IsInt()||d["version"].GetInt()!=1||
           !d.HasMember("files")||!d["files"].IsArray()||d["files"].Empty()||d["files"].Size()>8)
            throw std::runtime_error("invalid transaction journal; preserved");
        Changes changes;
        for(const auto &file:d["files"].GetArray()) {
            if(!file.IsObject()||!file.HasMember("name")||!file["name"].IsString()||!file.HasMember("data")||!file["data"].IsString())
                throw std::runtime_error("invalid transaction file entry; preserved");
            std::string name(file["name"].GetString(),file["name"].GetStringLength());
            if(!valid_name(name)||file["data"].GetStringLength()>32*1024*1024||changes.count(name))throw std::runtime_error("invalid transaction filename; preserved");
            changes.emplace(name,std::string(file["data"].GetString(),file["data"].GetStringLength()));
        }
        apply(changes);return true;
    }
};
}  
