#pragma once
#include <algorithm>
#include <cctype>
#include <filesystem>
#include <fstream>
#include <iterator>
#include <stdexcept>
#include <string>
#include <vector>
#ifdef _WIN32
#ifndef WIN32_LEAN_AND_MEAN
#define WIN32_LEAN_AND_MEAN
#endif
#include <windows.h>
#endif

namespace quality_utils {
namespace fs = std::filesystem;
using Cells = std::vector<std::string>;
inline std::string ascii_fold(std::string x) {
    std::string out;
    for(size_t i=0;i<x.size();++i) {
        unsigned char a=static_cast<unsigned char>(x[i]);
        if(a==0xD0&&i+1<x.size()) {
            unsigned char b=static_cast<unsigned char>(x[i+1]);
            if(b==0x81) {out+="\xD1\x91";++i;continue;}
            if(b>=0x90&&b<=0x9F) {out+=static_cast<char>(0xD0);out+=static_cast<char>(b+0x20);++i;continue;}
            if(b>=0xA0&&b<=0xAF) {out+=static_cast<char>(0xD1);out+=static_cast<char>(b-0x20);++i;continue;}
        }
        out+=static_cast<char>(std::tolower(a));
    }
    return out;
}
inline bool safe_name(const std::string &s) {
    if(s.empty()||s.size()>48) return false;
    for(unsigned char c:s) if(!((c>='a'&&c<='z')||(c>='A'&&c<='Z')||(c>='0'&&c<='9')||c=='-'||c=='_')) return false;
    return true;
}
inline Cells parse_csv_line(const std::string &line) {
    Cells result;std::string current;bool quoted=false;
    for(size_t i=0;i<line.size();++i){
        char c=line[i];
        if(c=='"') {
            if(quoted && i+1<line.size() && line[i+1]=='"') {current+='"';++i;}
            else quoted=!quoted;
        } else if(c==','&&!quoted) {result.push_back(current);current.clear();}
        else if(c!='\r') current+=c;
    }
    if(quoted) throw std::runtime_error("unterminated CSV quote");
    result.push_back(current);
    if(!result.empty()&&!result.front().empty()&&result.front().compare(0,3,"\xEF\xBB\xBF")==0) result.front().erase(0,3);
    return result;
}
inline bool contains(const Cells &row,const std::string &query) {
    auto lowered=ascii_fold(query);
    for(const auto &field:row) if(ascii_fold(field).find(lowered)!=std::string::npos) return true;
    return false;
}
struct Entry {std::string category;Cells cells;};
inline std::vector<Entry> lookup(const fs::path &directory,const std::string &query,const std::string &category="",size_t limit=40) {
    if(query.empty()||query.size()>120) throw std::runtime_error("query must be 1-120 bytes");
    if(!category.empty()&&!safe_name(category)) throw std::runtime_error("invalid category");
    if(!fs::is_directory(directory)) throw std::runtime_error("IDs directory missing");
    std::vector<fs::path> files;
    for(auto const &item:fs::directory_iterator(directory)) {
        if(!item.is_regular_file()||item.path().extension()!=".csv"||item.path().stem()=="index") continue;
        if(category.empty()||item.path().stem()==category) files.push_back(item.path());
    }
    std::sort(files.begin(),files.end());
    std::vector<Entry> out;
    for(const auto &path:files) {
        std::ifstream stream(path,std::ios::binary);if(!stream) continue;
        std::string line; bool header=true;size_t seen=0;
        while(std::getline(stream,line)) {
            if(header){header=false;continue;}
            if(++seen>100000) break;
            if(line.size()>16384) continue;
            auto cells=parse_csv_line(line);
            if(contains(cells,query)) {out.push_back({path.stem().string(),std::move(cells)});if(out.size()>=limit) return out;}
        }
    }
    return out;
}
inline std::vector<Entry> exact_id(const fs::path &directory,const std::string &category,const std::string &id) {
    if(!safe_name(category)||id.empty()||id.size()>32) throw std::runtime_error("invalid ID lookup");
    auto file=directory/(category+".csv");
    std::ifstream in(file,std::ios::binary);
    if(!in) throw std::runtime_error("ID table missing");
    std::vector<Entry> out; std::string line; bool header=true;
    while(std::getline(in,line)) {
        if(header){header=false;continue;}
        if(line.size()>16384) continue;
        auto cells=parse_csv_line(line);
        if(!cells.empty()&&cells[0]==id) out.push_back({category,std::move(cells)});
    }
    return out;
}
inline std::vector<std::string> categories(const fs::path &directory) {
    std::vector<std::string> out;
    if(!fs::is_directory(directory)) return out;
    for(const auto &item:fs::directory_iterator(directory))
        if(item.is_regular_file()&&item.path().extension()==".csv"&&item.path().stem()!="index") out.push_back(item.path().stem().string());
    std::sort(out.begin(),out.end());return out;
}
inline void atomic_text(const fs::path &path,const std::string &data) {
    fs::create_directories(path.parent_path());
    auto tmp=path;tmp+=".tmp";
    {std::ofstream out(tmp,std::ios::binary|std::ios::trunc);
     if(!out||!out.write(data.data(),static_cast<std::streamsize>(data.size()))) throw std::runtime_error("cannot write file");
     out.flush();if(!out) throw std::runtime_error("cannot flush file");}
#ifdef _WIN32
    if(!MoveFileExW(tmp.c_str(),path.c_str(),MOVEFILE_REPLACE_EXISTING|MOVEFILE_WRITE_THROUGH))
        throw std::runtime_error("cannot atomically replace file on Windows");
#else
    fs::rename(tmp,path);
#endif
}
inline std::string read_text(const fs::path &path,size_t limit=8*1024*1024) {
    if(!fs::is_regular_file(path)||fs::file_size(path)>limit) throw std::runtime_error("file missing or exceeds limit");
    std::ifstream in(path,std::ios::binary);
    std::string data((std::istreambuf_iterator<char>(in)),{});
    if(in.bad()) throw std::runtime_error("failed to read file");
    return data;
}
}
