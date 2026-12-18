namespace player_save {
using Json = rapidjson::Value;
using Writer = rapidjson::Writer<rapidjson::StringBuffer>;
static bool primary_valid = false;
static std::string last_snapshot;
static std::string primary_snapshot;

static std::filesystem::path path() {
    return std::filesystem::path(sloppy_cfg.save_directory) / "player.json";
}
static std::filesystem::path legacy_path() {
    return std::filesystem::path(sloppy_cfg.save_directory) / ("player_" + std::to_string(sloppy_cfg.player_uid) + ".json");
}
static std::filesystem::path backup_path(const std::filesystem::path &file) {
    auto backup = file;
    backup += ".bak";
    return backup;
}
static std::filesystem::path find_legacy_path() {
    auto current = legacy_path();
    if (std::filesystem::exists(current) || std::filesystem::exists(backup_path(current))) return current;
    auto dir = std::filesystem::path(sloppy_cfg.save_directory);
    if (!std::filesystem::is_directory(dir)) return {};
    std::filesystem::path sole;
    for (const auto &entry : std::filesystem::directory_iterator(dir)) {
        if (!entry.is_regular_file()) continue;
        auto name = entry.path().filename().string();
        if (name.compare(0, 7, "player_") || name.size() < 13 || name.substr(name.size() - 5) != ".json") continue;
        auto digits = name.substr(7, name.size() - 12);
        if (digits.empty() || !std::all_of(digits.begin(), digits.end(), [](unsigned char ch) { return ch >= '0' && ch <= '9'; })) continue;
        if (!sole.empty()) {
            sloppy_log("[SAVE] Multiple old profiles found; starting a new profile instead of guessing");
            return {};
        }
        sole = entry.path();
    }
    return sole;
}
static const Json &field(const Json &obj, const char *key) {
    if (!obj.IsObject() || !obj.HasMember(key)) throw std::runtime_error(std::string("missing save field: ") + key);
    return obj[key];
}
static int number(const Json &obj, const char *key, int min = 0, int max = INT32_MAX - 1) {
    const auto &v = field(obj,key);
    if (!v.IsInt() || v.GetInt() < min || v.GetInt() > max) throw std::runtime_error(std::string("invalid save field: ") + key);
    return v.GetInt();
}
static const Json &array(const Json &obj, const char *key, size_t limit) {
    const auto &v = field(obj,key);
    if (!v.IsArray() || v.Size() > limit) throw std::runtime_error(std::string("invalid save array: ") + key);
    return v;
}
static std::vector<int> integers(const Json &obj, const char *key, size_t limit) {
    std::vector<int> out;
    for (const auto &v : array(obj,key,limit).GetArray()) {
        if (!v.IsInt() || v.GetInt() < 0 || v.GetInt() >= INT32_MAX) throw std::runtime_error("invalid integer in save array");
        out.push_back(v.GetInt());
    }
    return out;
}
static void integer(Writer &w, const char *key, int v) { w.Key(key); w.Int(v); }
static void integers(Writer &w, const char *key, const std::vector<int> &values) {
    w.Key(key); w.StartArray(); for (int v : values) w.Int(v); w.EndArray();
}
static void location(Writer &w, const char *key, const YSLocation &v) {
    w.Key(key); w.StartObject(); integer(w,"scene",v.sceneid);
    w.Key("position"); w.StartArray(); w.Double(v.pos.x); w.Double(v.pos.y); w.Double(v.pos.z); w.EndArray();
    w.Key("rotation"); w.StartArray(); w.Double(v.rot.x); w.Double(v.rot.y); w.Double(v.rot.z); w.EndArray(); w.EndObject();
}
static YSLocation location(const Json &obj, const char *key) {
    const auto &v = field(obj,key);
    YSLocation out;
    out.sceneid = number(v,"scene",1);
    if (!exceloutput::scene_datas.count(out.sceneid) || !binoutput::scene_points.count(out.sceneid)) throw std::runtime_error("save references unknown scene");
    auto vector = [&](const char *name) {
        const auto &a = array(v,name,3);
        if (a.Size() != 3) throw std::runtime_error("invalid saved vector");
        for (const auto &n : a.GetArray()) if (!n.IsNumber() || !std::isfinite(n.GetDouble()) || std::abs(n.GetDouble()) > 10000000) throw std::runtime_error("invalid saved coordinate");
        return Vec3f(a[0].GetFloat(),a[1].GetFloat(),a[2].GetFloat());
    };
    out.pos = vector("position"); out.rot = vector("rotation");
    return out;
}
static std::string serialize() {
    rapidjson::StringBuffer buffer;
    Writer w(buffer);
    const auto &p = mainplayer;
    w.StartObject(); integer(w,"version",1); integer(w,"uid",sloppy_cfg.player_uid);
    integer(w,"last_guid",last_guid.load());
    integer(w,"adventure_rank",p.adventure_rank); integer(w,"adventure_exp",p.adventure_exp);
    integer(w,"mora",p.mora); integer(w,"primogems",p.primogems); integer(w,"game_time",p.game_time);
    w.Key("quests"); w.StartArray(); for (const auto &q : p.quest_states) { w.StartArray(); w.Int(q.first); w.Int(q.second); w.EndArray(); } w.EndArray();
    w.Key("native_story");w.String(p.native_story_state.c_str());
    integer(w,"statue_city_level",p.statue_city_level); integer(w,"statue_city_crystals",p.statue_city_crystals);
    location(w,"location",p.current_location); location(w,"safe_location",p.safe_location); location(w,"return_location",p.return_location);
    integers(w,"team",p.team_avatars); integer(w,"current_avatar",p.team_current_avatar_guid);
    w.Key("items"); w.StartArray();
    for (const auto &entry : p.items) {
        const auto &i = entry.second;
        w.StartObject(); integer(w,"guid",i.guid); integer(w,"id",i.item_id); integer(w,"count",i.material.count);
        integers(w,"weapon",{i.weapon.level,i.weapon.exp,i.weapon.promote_level});
        integers(w,"reliquary",{i.reliquary.level,i.reliquary.exp,i.reliquary.promote_level,i.reliquary.main_prop_id});
        integers(w,"append_props",i.reliquary.append_prop_ids); w.EndObject();
    }
    w.EndArray(); w.Key("avatars"); w.StartArray();
    for (const auto &entry : p.avatars) {
        const auto &a = entry.second;
        w.StartObject(); integer(w,"guid",a.avatar_guid); integer(w,"id",a.avatar_id);
        integer(w,"level",a.level); integer(w,"exp",a.exp); integer(w,"promote_level",a.promote_level);
        integer(w,"skill_depot",a.skill_depot_id); integer(w,"weapon",a.weapon_guid);
        integers(w,"reliquaries",{a.reliquary_bracer_guid,a.reliquary_dress_guid,a.reliquary_shoes_guid,a.reliquary_ring_guid,a.reliquary_necklace_guid});
        integers(w,"talents",a.talent_ids); w.EndObject();
    }
    w.EndArray(); w.EndObject();
    if (!w.IsComplete()) throw std::runtime_error("could not serialize player");
    return std::string(buffer.GetString(),buffer.GetSize()) + "\n";
}
static void restore(const std::filesystem::path &file) {
    if (std::filesystem::file_size(file) > 32 * 1024 * 1024) throw std::runtime_error("save exceeds 32 MiB");
    std::ifstream in(file,std::ios::binary);
    std::string text((std::istreambuf_iterator<char>(in)),{});
    rapidjson::Document d; d.Parse(text.data(),text.size());
    if (d.HasParseError() || !d.IsObject() || number(d,"version",1,1) != 1 || !d.HasMember("uid") || !d["uid"].IsInt() || d["uid"].GetInt() < 1) throw std::runtime_error("invalid save JSON/version/UID");
    YSPlayer p;
    int max_guid = number(d,"last_guid");
    std::unordered_set<int> guids;
    auto reserve_guid = [&](int guid) {
        if (!guids.insert(guid).second) throw std::runtime_error("duplicate saved GUID");
        max_guid = std::max(max_guid,guid);
    };
    p.current_location = location(d,"location"); p.safe_location = location(d,"safe_location"); p.return_location = location(d,"return_location");
    p.adventure_rank = number(d,"adventure_rank",1,999); p.adventure_exp = number(d,"adventure_exp");
    p.mora = number(d,"mora"); p.primogems = number(d,"primogems");
    if (d.HasMember("game_time")) p.game_time=number(d,"game_time",0,86399);
    if(d.HasMember("native_story")) {
        if(!d["native_story"].IsString()||d["native_story"].GetStringLength()>1024*1024)throw std::runtime_error("invalid native story save");
        p.native_story_state.assign(d["native_story"].GetString(),d["native_story"].GetStringLength());
    }
     
     
    if(d.HasMember("statue_city_level"))p.statue_city_level=number(d,"statue_city_level",1,10);
    if(d.HasMember("statue_city_crystals"))p.statue_city_crystals=number(d,"statue_city_crystals",0,1000);
     
     
    if (d.HasMember("quests")) { for (const auto &q : array(d,"quests",10000).GetArray()) {
        if (!q.IsArray() || q.Size()!=2 || !q[0].IsInt() || q[0].GetInt()<=0 || !q[1].IsInt() || q[1].GetInt()<0 || q[1].GetInt()>6) throw std::runtime_error("invalid saved quest");
        p.quest_states.emplace(q[0].GetInt(),q[1].GetInt());
    }}
    for (const auto &v : array(d,"items",100000).GetArray()) {
        YSPlayerItem i;
        i.guid = number(v,"guid",1); i.item_id = number(v,"id",1); i.material.count = number(v,"count",1);
        reserve_guid(i.guid);
        if (!exceloutput::item_datas.count(i.item_id)) throw std::runtime_error("unknown saved item ID");
        auto weapon = integers(v,"weapon",3), relic = integers(v,"reliquary",4);
        if (weapon.size()!=3 || relic.size()!=4 || weapon[0]<1 || weapon[0]>90 || weapon[2]>6 || relic[0]>21 || relic[2]>6) throw std::runtime_error("invalid saved equipment stats");
        i.weapon.level=weapon[0]; i.weapon.exp=weapon[1]; i.weapon.promote_level=weapon[2];
        i.reliquary.level=relic[0]; i.reliquary.exp=relic[1]; i.reliquary.promote_level=relic[2]; i.reliquary.main_prop_id=relic[3];
        i.reliquary.append_prop_ids=integers(v,"append_props",128);
        p.items.emplace(i.guid,std::move(i));
    }
    for (const auto &v : array(d,"avatars",1000).GetArray()) {
        YSAvatar a;
        a.avatar_guid=number(v,"guid",1); a.avatar_id=number(v,"id",1); reserve_guid(a.avatar_guid);
        if (!exceloutput::avatar_datas.count(a.avatar_id) || !p.avatars_by_id_ref.emplace(a.avatar_id,a.avatar_guid).second) throw std::runtime_error("unknown/duplicate saved avatar ID");
        a.level=number(v,"level",1,90); a.exp=number(v,"exp"); a.promote_level=number(v,"promote_level",0,6);
        a.skill_depot_id=number(v,"skill_depot",1);
        if (!exceloutput::avatar_skill_depot_datas.count(a.skill_depot_id)) throw std::runtime_error("unknown saved skill depot");
        a.weapon_guid=number(v,"weapon",1);
        auto relics=integers(v,"reliquaries",5);
        if (relics.size()!=5) throw std::runtime_error("invalid saved artifact slots");
        a.reliquary_bracer_guid=relics[0]; a.reliquary_dress_guid=relics[1]; a.reliquary_shoes_guid=relics[2];
        a.reliquary_ring_guid=relics[3]; a.reliquary_necklace_guid=relics[4]; a.talent_ids=integers(v,"talents",1000);
        for (int talent : a.talent_ids) if (!exceloutput::talent_skill_datas.count(talent)) throw std::runtime_error("unknown saved talent");
        auto equip = [&](int guid, EquipType slot) {
            if (!guid) return;
            if (!p.items.count(guid) || p.items.at(guid).get_excel()->equip_type!=slot || !p.equips_ref.emplace(guid,a.avatar_guid).second) throw std::runtime_error("invalid/duplicate saved equipment");
        };
        equip(a.weapon_guid,EquipType::EQUIP_WEAPON);
        for (int slot=1;slot<=5;++slot) equip(relics[slot-1],static_cast<EquipType>(slot));
        a.avatar_entity_id=get_next_runtime_entity_id(RuntimeIDCategory::AVATAR_CATE);
        a.weapon_entity_id=get_next_runtime_entity_id(RuntimeIDCategory::GADGET_CATE);
        p.avatars.emplace(a.avatar_guid,std::move(a));
    }
    p.team_avatars=integers(d,"team",4); p.team_current_avatar_guid=number(d,"current_avatar",1);
    std::unordered_set<int> team;
    for (int guid : p.team_avatars) if (!p.avatars.count(guid) || !team.insert(guid).second) throw std::runtime_error("invalid saved team");
    if (team.empty() || !team.count(p.team_current_avatar_guid)) throw std::runtime_error("invalid saved current avatar");
    p.team_entity_id=get_next_runtime_entity_id(RuntimeIDCategory::MANAGER_CATE);
    mainplayer=std::move(p);
    for (auto &entry : mainplayer.avatars) entry.second.owning_player=&mainplayer;
    last_guid=max_guid;
    primary_snapshot=text;
}
static void load() {
    if (!sloppy_cfg.saves_enabled) { init_mainplayer(); return; }
    auto file = path();
    auto backup = backup_path(file);
    bool current_format = true;
    if (!std::filesystem::exists(file) && !std::filesystem::exists(backup)) {
        file = find_legacy_path();
        if (file.empty()) { init_mainplayer(); return; }
        backup = backup_path(file);
        current_format = false;
    }
    try {
        restore(file);
        primary_valid = current_format;
        sloppy_log("[SAVE] Loaded %s",file.c_str());
        return;
    } catch (const std::exception &e) { sloppy_log("[SAVE] Primary unavailable: %s",e.what()); }
    try {
        restore(backup);
        primary_valid = false;
        sloppy_log("[SAVE] Recovered backup %s",backup.c_str());
    } catch (const std::exception &e) {
        throw std::runtime_error(std::string("both saves unavailable; files preserved: ")+e.what());
    }
}
static void flush_file(const std::filesystem::path &file, const std::string &text) {
    #ifdef _WIN32
    FILE *f=_wfopen(file.c_str(), L"wb");
#else
    FILE *f=fopen(file.c_str(), "wb");
#endif
    if (!f) throw std::runtime_error("cannot open temporary save");
    bool ok=fwrite(text.data(),1,text.size(),f)==text.size();
    if (fflush(f)!=0) ok=false;
#ifndef _WIN32
    if (fsync(fileno(f))!=0) ok=false;
#endif
    if (fclose(f)!=0) ok=false;
    if (!ok) throw std::runtime_error("cannot flush temporary save");
}
 
static void replace_file(const std::filesystem::path &temp,const std::filesystem::path &dest) {
#ifdef _WIN32
    if(!MoveFileExW(temp.c_str(),dest.c_str(),MOVEFILE_REPLACE_EXISTING|MOVEFILE_WRITE_THROUGH))
        throw std::runtime_error("cannot replace saved file on Windows");
#else
    std::filesystem::rename(temp,dest);
#endif
}
static bool save() {
    if (!sloppy_cfg.saves_enabled) return true;
    try {
        std::lock_guard<std::recursive_mutex> lock(player_state_mutex);
        auto text=serialize();
        if (text==last_snapshot) return true;
        auto file=path(); std::filesystem::create_directories(file.parent_path());
        auto tmp=file; tmp += ".tmp"; flush_file(tmp,text);
        if (primary_valid && std::filesystem::exists(file)) {
            auto backup=file; backup += ".bak"; auto backup_tmp=backup; backup_tmp += ".tmp";
            std::ifstream old(file,std::ios::binary);
            std::string previous((std::istreambuf_iterator<char>(old)),{});
            if (!old.bad() && previous==primary_snapshot) {
                flush_file(backup_tmp,previous);
                replace_file(backup_tmp,backup);
            }
        }
        replace_file(tmp,file);
        primary_valid=true; primary_snapshot=text; last_snapshot=std::move(text);
        sloppy_log("[SAVE] Saved %s",file.string().c_str()); return true;
    } catch (const std::exception &e) { command_error(e.what()); sloppy_log("[SAVE] Failed (previous save preserved): %s",e.what()); return false; }
}
}  
