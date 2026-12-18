 
 
namespace mail_system {
namespace fs = std::filesystem;
struct Gift { uint32_t id=0; uint32_t count=0; };
struct Letter {
    uint32_t id=0;
    std::string sender,title,body;
    uint32_t timestamp=0;
    bool read=false, claimed=false;
    std::vector<Gift> gifts;
};
static std::vector<Letter> inbox;
static bool loaded=false;
static bool primary_valid=false;
static uint32_t next_id=1;

static fs::path mailbox_path() {
    return fs::path(sloppy_cfg.save_directory) / ("mailbox_" + std::to_string(sloppy_cfg.player_uid) + ".json");
}
static void check_text(const std::string &v, size_t max, const char *name) {
    if(v.empty() || v.size()>max || v.find('\0')!=std::string::npos)
        throw std::runtime_error(std::string("mail ")+name+" must be 1.."+std::to_string(max)+" bytes");
}
static uint32_t number(const rapidjson::Value &obj,const char*key,uint32_t min=0,uint32_t max=INT32_MAX-1) {
    if (!obj.IsObject() || !obj.HasMember(key) || !obj[key].IsUint() || obj[key].GetUint()<min || obj[key].GetUint()>max)
        throw std::runtime_error(std::string("invalid mail field: ")+key);
    return obj[key].GetUint();
}
static std::string str(const rapidjson::Value &obj,const char*key,size_t max) {
    if(!obj.IsObject() || !obj.HasMember(key) || !obj[key].IsString())
        throw std::runtime_error(std::string("missing mail text: ")+key);
    std::string result(obj[key].GetString(),obj[key].GetStringLength());
    check_text(result,max,key);
    return result;
}
static std::vector<Gift> gifts_from(const rapidjson::Value &value) {
    if(!value.IsArray() || value.Size()>10) throw std::runtime_error("mail: maximum 10 gifts");
    std::vector<Gift> gifts;
    for(const auto &element:value.GetArray()) {
        Gift gift{number(element,"id",1),number(element,"count",1,1000000)};
        auto it=exceloutput::item_datas.find(gift.id);
        if(it==exceloutput::item_datas.end()) throw std::runtime_error("mail: item id not in CBT1 data: "+std::to_string(gift.id));
        auto type=it->second.type;
        if(gift.id!=201 && gift.id!=202 && type!=ItemType::ITEM_MATERIAL && type!=ItemType::ITEM_WEAPON && type!=ItemType::ITEM_RELIQUARY)
            throw std::runtime_error("mail: unsupported item type: "+std::to_string(gift.id));
        if(type!=ItemType::ITEM_MATERIAL && gift.id!=201 && gift.id!=202 && gift.count>100)
            throw std::runtime_error("mail: maximum 100 weapon/artifact copies per gift");
        gifts.push_back(gift);
    }
    return gifts;
}
static std::string serialize() {
    rapidjson::StringBuffer output;
    rapidjson::Writer<rapidjson::StringBuffer> w(output);
    w.StartObject(); w.Key("version"); w.Uint(1);w.Key("next_id");w.Uint(next_id);
    w.Key("letters"); w.StartArray();
    for(const auto &l:inbox) {
        w.StartObject();
        w.Key("id");w.Uint(l.id);w.Key("sender");w.String(l.sender.c_str());
        w.Key("title");w.String(l.title.c_str());w.Key("content");w.String(l.body.c_str());
        w.Key("timestamp");w.Uint(l.timestamp);w.Key("read");w.Bool(l.read);
        w.Key("claimed");w.Bool(l.claimed);w.Key("attachments");w.StartArray();
        for(const auto &g:l.gifts) {w.StartObject();w.Key("id");w.Uint(g.id);w.Key("count");w.Uint(g.count);w.EndObject();}
        w.EndArray();w.EndObject();
    }
    w.EndArray();w.EndObject();
    return std::string(output.GetString(),output.GetSize());
}
static void persist() {
    auto file=mailbox_path();
    durable_store::Changes changes{{file.filename().string(),serialize()}};
    if(primary_valid&&fs::exists(file))changes[file.filename().string()+".bak"]=quality_utils::read_text(file,1024*1024);
    durable_store::Store store(sloppy_cfg.save_directory);
    try {store.commit(changes);}catch(const std::exception &e) {
        if(store.pending()) {
            sloppy_log("[MAIL] Committed transaction needs recovery; stopping without autosave: %s",e.what());
            std::_Exit(74);
        }
        throw;
    }
    primary_valid=true;
}
static void load_file(const fs::path &file) {
    if(fs::file_size(file)>1024*1024) throw std::runtime_error("mailbox exceeds 1 MiB");
    std::ifstream in(file,std::ios::binary);
    if(!in) throw std::runtime_error("cannot open mailbox");
    std::string s((std::istreambuf_iterator<char>(in)),{});
    if(s.size()>1024*1024) throw std::runtime_error("mailbox exceeds 1 MiB");
    rapidjson::Document d; d.Parse(s.c_str());
    if(d.HasParseError() || !d.IsObject() || !d.HasMember("letters") || !d["letters"].IsArray())
        throw std::runtime_error("invalid mailbox.json; backup is *.bak");
    number(d,"version",1,1);
    if(d["letters"].Size()>500) throw std::runtime_error("mailbox exceeds 500 letters");
    std::vector<Letter> temp;
    std::set<uint32_t> ids;
    uint32_t max_id=0;
    for(const auto &v:d["letters"].GetArray()) {
        Letter l;
        l.id=number(v,"id",1);l.sender=str(v,"sender",128);l.title=str(v,"title",160);
        if(!ids.insert(l.id).second) throw std::runtime_error("duplicate mail ID");
        l.body=str(v,"content",8192);l.timestamp=number(v,"timestamp",0,INT32_MAX);
        if(!v.HasMember("read") || !v["read"].IsBool() || !v.HasMember("claimed") || !v["claimed"].IsBool() || !v.HasMember("attachments"))
            throw std::runtime_error("mailbox: invalid letter state");
        l.read=v["read"].GetBool();l.claimed=v["claimed"].GetBool();
        l.gifts=gifts_from(v["attachments"]);max_id=std::max(max_id,l.id);temp.push_back(std::move(l));
    }
    auto next=std::max(max_id+1,number(d,"next_id",1));
    inbox=std::move(temp);next_id=next;
    loaded=true;
    sloppy_log("[MAIL] Loaded %zu saved letters",inbox.size());
}
static void ensure_loaded() {
    if(loaded)return;
    auto file=mailbox_path();auto backup=file;backup+=".bak";
    if(!fs::exists(file)&&!fs::exists(backup)){loaded=true;return;}
    try {load_file(file);primary_valid=true;return;}
    catch(const std::exception &e){sloppy_log("[MAIL] Primary unavailable: %s",e.what());}
    try {load_file(backup);primary_valid=false;sloppy_log("[MAIL] Recovered backup; damaged primary is preserved until next save");return;}
    catch(const std::exception &e){throw std::runtime_error(std::string("mailbox and backup unavailable; preserved both: ")+e.what());}
}
static void add_to_packet(const Letter &l, MailData *data) {
    data->set_mailid(l.id);data->set_index(l.id);
    auto *text=data->mutable_mailtextcontent();text->set_sender(l.sender);text->set_title(l.title);text->set_content(l.body);
    for(const Gift &g:l.gifts) {auto *i=data->add_itemlist();i->set_itemid(g.id);i->set_itemnum(g.count);}
    data->set_sendtime(l.timestamp);data->set_expiretime(0);
    data->set_isread(l.read);data->set_isattachmentgot(l.claimed);
}
static void notify() {
    if(mainconn.peer==nullptr || mainconn.player!=&mainplayer)return;
    ClientNewMailNotify info;
    for(const auto &l:inbox) {
        if(!l.read)info.set_notreadnum(info.notreadnum()+1);
        if(!l.claimed && !l.gifts.empty())info.set_notgotattachmentnum(info.notgotattachmentnum()+1);
    }
    mainconn.send_packet(&info);
}
static void changed(const Letter &l) {
    if(mainconn.peer==nullptr || mainconn.player!=&mainplayer)return;
    MailChangeNotify update;add_to_packet(l,update.add_maillist());mainconn.send_packet(&update);notify();
}
static std::string safe_name(const std::string &s) {
    if(s.empty()||s.size()>48 || !std::all_of(s.begin(),s.end(),[](unsigned char c){return std::isalnum(c)||c=='_'||c=='-';}))
        throw std::runtime_error("draft name must use 1..48 ASCII letters, numbers, _ or -");
    return s;
}
static void send_draft(const std::string &name) {
    ensure_loaded();
    if(inbox.size()>=500 || next_id>=INT32_MAX)throw std::runtime_error("mailbox full");
    fs::path file=fs::path("mail_drafts")/(safe_name(name)+".json");
    std::ifstream in(file,std::ios::binary);
    if(!in)throw std::runtime_error("draft not found: "+file.string());
    std::string s((std::istreambuf_iterator<char>(in)),{});
    if(s.size()>16000)throw std::runtime_error("draft too large");
    rapidjson::Document d;d.Parse(s.c_str());
    if(d.HasParseError()||!d.IsObject()||!d.HasMember("attachments"))throw std::runtime_error("invalid draft JSON");
    Letter l;l.id=next_id;l.sender=str(d,"sender",128);l.title=str(d,"title",160);
    l.body=str(d,"content",8192);l.gifts=gifts_from(d["attachments"]);
    l.timestamp=static_cast<uint32_t>(std::time(nullptr));
    inbox.push_back(l);++next_id;
    try {persist();}catch(...) {--next_id;inbox.pop_back();throw;}
    changed(inbox.back());
    sloppy_log("[MAIL] Sent #%u: %s (%zu attachments)",l.id,l.title.c_str(),l.gifts.size());
}
static Letter *find(uint32_t id) {
    for(auto &l:inbox) if(l.id==id)return &l;
    return nullptr;
}
static void console(const std::vector<std::string> &args) {
    ensure_loaded();
    if(args.empty()||args[0]=="list") {
        sloppy_log("[MAIL] %zu letters",inbox.size());
        for(const auto &l:inbox)sloppy_log("#%u [%s%s] %s — %s (%zu gifts)",l.id,l.read?"read":"new",l.claimed?", claimed":"",l.sender.c_str(),l.title.c_str(),l.gifts.size());
        return;
    }
    if(args[0]=="send") {
        if(args.size()!=2) throw std::runtime_error("usage: mail send <draft_name> (mail_drafts/<name>.json)");
        send_draft(args[1]);return;
    }
    if(args.size()!=2) throw std::runtime_error("usage: mail list | mail show <id> | mail delete <id> | mail send <draft_name>");
    size_t pos=0;uint32_t id=0;
    try {unsigned long v=std::stoul(args[1],&pos);if(pos!=args[1].size()||v>UINT32_MAX)throw std::invalid_argument("id");id=static_cast<uint32_t>(v);}
    catch(...) {throw std::runtime_error("mail: invalid ID");}
    Letter *l=find(id);if(!l)throw std::runtime_error("mail not found");
    if(args[0]=="show") {
        sloppy_log("[MAIL] #%u | %s | %s",l->id,l->sender.c_str(),l->title.c_str());
        sloppy_log("%s",l->body.c_str());
        for(auto g:l->gifts)sloppy_log("gift: %u x%u",g.id,g.count);
        sloppy_log("read=%d claimed=%d",l->read,l->claimed);return;
    }
    if(args[0]=="delete") {
         
        if(!l->claimed && !l->gifts.empty())throw std::runtime_error("claim gifts in game before deleting this mail");
        inbox.erase(std::remove_if(inbox.begin(),inbox.end(),[id](const Letter&e){return e.id==id;}),inbox.end());
        persist();
        if(mainconn.peer && mainconn.player==&mainplayer) {MailChangeNotify delta;delta.add_delmailidlist(id);mainconn.send_packet(&delta);notify();}
        sloppy_log("[MAIL] Deleted #%u",id);return;
    }
    throw std::runtime_error("usage: mail list | mail show <id> | mail delete <id> | mail send <draft_name>");
}
static void dispatch(std::string, std::vector<std::string> args) {
    try {console(args);}catch(const std::exception &e){command_error(e.what());sloppy_log("[MAIL] %s",e.what());}
}
static void register_commands();
static void get_all(YSConnection *conn) {
    ensure_loaded();
    GetAllMailRsp response;response.set_retcode(Retcode::RET_SUCC);
    for(const Letter &l:inbox)add_to_packet(l,response.add_maillist());
    conn->send_packet(&response);
}
static void read(YSConnection *conn,const ReadMailNotify *req) {
    ensure_loaded();bool dirty=false;
    for(uint32_t id:req->mailidlist())if(Letter *l=find(id))if(!l->read) {l->read=true;dirty=true;}
    if(dirty){persist();notify();}
}
static void reward(YSConnection *conn,const GetMailItemReq *req) {
    ensure_loaded();GetMailItemRsp response;
    if(!sloppy_cfg.saves_enabled) {
        sloppy_log("[MAIL] Enable saves before claiming persistent rewards");
        response.set_retcode(Retcode::RET_FAIL);conn->send_packet(&response);return;
    }
     
    std::vector<Letter*> selected;std::set<uint32_t> seen;
    long long add_mora=0,add_primo=0;size_t new_slots=0;
    std::unordered_map<uint32_t,long long> summed_materials;
    for(uint32_t id:req->mailidlist()) {
        auto *letter=find(id);
        if(!letter || letter->claimed || !seen.insert(id).second) {response.set_retcode(Retcode::RET_MAIL_ITEM_NOT_GET);conn->send_packet(&response);return;}
        selected.push_back(letter);
        for(auto &g:letter->gifts) {
            if(g.id==201)add_primo+=g.count;
            else if(g.id==202)add_mora+=g.count;
            else {
                auto data=exceloutput::item_datas.at(g.id);
                if(data.type==ItemType::ITEM_MATERIAL) {
                    summed_materials[g.id]+=g.count;
                } else new_slots+=g.count;
            }
        }
    }
    for(const auto &sum:summed_materials) {
        bool found=false;
        for(const auto &entry:mainplayer.items)if(entry.second.item_id==(int)sum.first) {
            found=true;
            if(sum.second>INT32_MAX-1-entry.second.material.count) {
                response.set_retcode(Retcode::RET_MAIL_ITEM_NUM_EXCEED);conn->send_packet(&response);return;
            }
        }
        if(!found) ++new_slots;
    }
    if(add_mora>INT32_MAX-1-mainplayer.mora || add_primo>INT32_MAX-1-mainplayer.primogems || mainplayer.items.size()+new_slots>100000) {
        response.set_retcode(Retcode::RET_MAIL_ITEM_NUM_EXCEED);conn->send_packet(&response);return;
    }
    if(selected.empty()) {response.set_retcode(Retcode::RET_MAIL_ITEM_NOT_GET);conn->send_packet(&response);return;}
    const auto before_player=player_save::serialize();
    const auto before_mail=serialize();
    std::set<int> changed_items;
    try {
    for(auto *letter:selected)for(auto &g:letter->gifts) {
        auto *reward=response.add_itemlist();reward->set_itemid(g.id);reward->set_itemnum(g.count);
        if(g.id==201){mainplayer.primogems+=g.count;continue;}
        if(g.id==202){mainplayer.mora+=g.count;continue;}
        auto data=exceloutput::item_datas.at(g.id);
        if(data.type==ItemType::ITEM_MATERIAL) {
            YSPlayerItem *item=nullptr;
            for(auto &existing:mainplayer.items)if(existing.second.item_id==(int)g.id){item=&existing.second;break;}
            if(!item){item=mainplayer.add_item(g.id);item->material.count=0;}
            item->material.count+=g.count;
            changed_items.insert(item->guid);
        } else {
            for(uint32_t n=0;n<g.count;++n){auto *item=mainplayer.add_item(g.id);changed_items.insert(item->guid);}
        }
    }
    for(auto *l:selected){l->claimed=true;response.add_mailidlist(l->id);}
    const auto after_player=player_save::serialize();const auto after_mail=serialize();
    const auto mailbox=mailbox_path().filename().string();
    durable_store::Store(sloppy_cfg.save_directory).commit({
        {"player.json",after_player},{"player.json.bak",after_player},
        {mailbox,after_mail},{mailbox+".bak",after_mail},
        {"mail_claim_profile_before.json",before_player},{"mail_claim_mailbox_before.json",before_mail}
    });
    player_save::primary_valid=true;player_save::primary_snapshot=after_player;player_save::last_snapshot=after_player;
    primary_valid=true;
    } catch(const std::exception &e) {
         
         
        sloppy_log("[MAIL] Reward transaction failed; stopping for recovery: %s",e.what());std::_Exit(74);
    }
    if(!changed_items.empty()) {
        StoreItemChangeNotify notice;notice.set_storetype(StoreType::STORE_PACK);
        for(int guid:changed_items)mainplayer.items.at(guid).make_item_proto(notice.add_itemlist());
        conn->send_packet(&notice);
    }
    if(add_mora||add_primo){PlayerPropNotify notice;mainplayer.fill_player_props(notice.mutable_propmap());conn->send_packet(&notice);}
    for(auto *l:selected)changed(*l);
    response.set_retcode(Retcode::RET_SUCC);
    conn->send_packet(&response);
    sloppy_log("[MAIL] Claimed rewards from %zu mail(s)",selected.size());
}
static void erase(YSConnection *conn,const DelMailReq *req) {
    ensure_loaded();DelMailRsp response;response.set_retcode(Retcode::RET_SUCC);
    for(uint32_t id:req->mailidlist()){
        auto *l=find(id);if(!l || (!l->claimed&&!l->gifts.empty())){response.set_retcode(Retcode::RET_MAIL_ITEM_NOT_GET);conn->send_packet(&response);return;}
    }
    for(uint32_t id:req->mailidlist()){
        inbox.erase(std::remove_if(inbox.begin(),inbox.end(),[id](const Letter &l){return l.id==id;}),inbox.end());
        response.add_mailidlist(id);
    }
    persist();conn->send_packet(&response);notify();
}
}  
