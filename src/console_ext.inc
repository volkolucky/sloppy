namespace console_ext {
namespace fs = std::filesystem;

static std::vector<std::string> tokens(const std::vector<std::string> &raw) {
    std::vector<std::string> out;
    for (const auto &s : raw) if (!s.empty()) out.push_back(s);
    return out;
}
static int integer(const std::string &text, int low, int high) {
    size_t consumed = 0;
    long long n = std::stoll(text, &consumed);
    if (consumed != text.size() || n < low || n > high) throw std::runtime_error("value outside permitted range");
    return static_cast<int>(n);
}
static float floating(const std::string &text) {
    size_t consumed = 0;
    float n = std::stof(text, &consumed);
    if (consumed != text.size() || !std::isfinite(n) || std::abs(n) > 1000000.0f)
        throw std::runtime_error("invalid coordinate");
    return n;
}
static void need(const std::vector<std::string> &a, size_t n, const char *usage) {
    if (a.size() < n) throw std::runtime_error(std::string("usage: ") + usage);
}
static bool online() { return mainconn.peer != nullptr && mainconn.player == &mainplayer; }
static void offline_required() {
    if (online()) throw std::runtime_error("disconnect the game before restoring or deleting characters");
}
static void save_now() {
    if (!player_save::save()) throw std::runtime_error("failed to save profile");
}
static fs::path snapshots_dir() { return fs::path(sloppy_cfg.save_directory) / "snapshots"; }
static fs::path snapshot_path(const std::string &name) {
    if (name.empty() || name.size() > 64 || name == "." || name == ".." ||
        !std::all_of(name.begin(),name.end(),[](unsigned char c) { return std::isalnum(c) || c == '_' || c == '-'; }))
        throw std::runtime_error("snapshot name: 1-64 ASCII letters, digits, _ or -");
    return snapshots_dir() / (name + ".json");
}
static void create_snapshot(const std::string &name) {
    auto file = snapshot_path(name);
    fs::create_directories(file.parent_path());
    auto temp = file; temp += ".tmp";
    player_save::flush_file(temp, player_save::serialize());
    player_save::replace_file(temp,file);
}
static void backup_undo() { create_snapshot("_undo"); }
static void restore_snapshot(const std::string &name) {
    offline_required();
    auto file = snapshot_path(name);
    if (!fs::exists(file)) throw std::runtime_error("snapshot not found");
    if (name != "_undo") backup_undo();
    player_save::restore(file);
    player_save::primary_valid = false;
    player_save::last_snapshot.clear();
    save_now();
}
static void update_config(const std::string &section, const std::string &key, const std::string &value) {
    const auto config=fs::path(fs::exists("sloppy.cfg")?"sloppy.cfg":"soggy.cfg");
    std::ifstream in(config, std::ios::binary);
    if (!in) throw std::runtime_error("sloppy.cfg / legacy soggy.cfg not found");
    std::string data((std::istreambuf_iterator<char>(in)), {});
    std::string marker = "[" + section + "]";
    size_t pos = data.find(marker);
    if (pos == std::string::npos || (pos && data[pos-1]!='\n')) throw std::runtime_error("configuration section missing");
    size_t section_end = data.find('\n',pos);
    if (section_end == std::string::npos) throw std::runtime_error("configuration section malformed");
    auto next = data.find("\n[",section_end);
    auto prefix = key + "=";
    auto at = data.find("\n"+prefix,section_end);
    if (at != std::string::npos && (next == std::string::npos || at < next)) {
        auto end = data.find('\n',at+1);
        data.replace(at+1,(end==std::string::npos ? data.size():end)-(at+1),prefix+value);
    } else {
        data.insert(section_end+1,prefix+value+"\n");
    }
    auto tmp=config;tmp+=".tmp";
    player_save::flush_file(tmp,data);
    player_save::replace_file(tmp,config);
}
static void sync_props() {
    if (!online()) return;
    PlayerPropNotify notify;
    mainplayer.fill_player_props(notify.mutable_propmap());
    mainconn.send_packet(&notify);
}
static void sync_item(const YSPlayerItem &item) {
    if (!online()) return;
    StoreItemChangeNotify notify;
    notify.set_storetype(StoreType::STORE_PACK);
    item.make_item_proto(notify.add_itemlist());
    mainconn.send_packet(&notify);
}
static void sync_item_remove(int guid) {
    if (!online()) return;
    StoreItemDelNotify notify;
    notify.set_storetype(StoreType::STORE_PACK);
    notify.add_guidlist(guid);
    mainconn.send_packet(&notify);
}
static void sync_avatar(const YSAvatar &a) {
    if (!online()) return;
    AvatarAddNotify notify;
    AvatarInfo *info = notify.mutable_avatar();
    info->set_avatarid(a.avatar_id); info->set_guid(a.avatar_guid);
    info->set_lifestate(LifeState::LIFE_ALIVE);
    info->add_equipguidlist(a.weapon_guid);
    a.fill_avatar_props(info->mutable_propmap());
    a.fill_avatar_fight_props(info->mutable_fightpropmap());
    info->set_skilldepotid(a.skill_depot_id);
    for (int talent : a.talent_ids) info->add_talentidlist(talent);
    notify.set_isinteam(false);
    mainconn.send_packet(&notify);
}
static void update_avatar_props(const YSAvatar &a) {
    if (!online()) return;
    AvatarPropNotify notify;
    notify.set_avatarguid(a.avatar_guid);
    (*notify.mutable_propmap())[PropType::PROP_LEVEL] = a.level;
    (*notify.mutable_propmap())[PropType::PROP_EXP] = a.exp;
    (*notify.mutable_propmap())[PropType::PROP_BREAK_LEVEL] = a.promote_level;
    mainconn.send_packet(&notify);
}
static void sync_fight() {
    if (!online()) return;
    for (const auto &entry : mainplayer.avatars) {
        AvatarFightPropNotify notify;
        notify.set_avatarguid(entry.second.avatar_guid);
        entry.second.fill_avatar_fight_props(notify.mutable_fightpropmap());
        mainconn.send_packet(&notify);
    }
}
static void sync_depot(const YSAvatar &a) {
    if (!online()) return;
    AvatarSkillDepotChangeNotify n;
    n.set_avatarguid(a.avatar_guid);
    n.set_entityid(a.avatar_entity_id);
    n.set_skilldepotid(a.skill_depot_id);
    for (int talent : a.talent_ids) n.add_talentidlist(talent);
    mainconn.send_packet(&n);
}
static void sync_team() {
    if (!online()) return;
    AvatarTeamUpdateNotify n;
    AvatarTeam *team = &(*n.mutable_avatarteammap())[PLAYER_TEAM_ID];
    for (int guid : mainplayer.team_avatars) {
        team->add_avatarguidlist(guid);
        const auto &a = mainplayer.avatars.at(guid);
        n.mutable_avatarentityidmap()->insert({static_cast<uint64_t>(guid),static_cast<uint32_t>(a.avatar_entity_id)});
    }
    mainconn.send_packet(&n);
}
static void sync_quest(int id, int state) {
    if (!online()) return;
    QuestListUpdateNotify n;
    auto *q=n.add_questlist();
    q->set_questid(id); q->set_state(state);
    mainconn.send_packet(&n);
}
static void sync_time() {
    if (!online()) return;
    PlayerGameTimeNotify n;
    n.set_uid(sloppy_cfg.player_uid); n.set_gametime(mainplayer.game_time);
    mainconn.send_packet(&n);
    SceneTimeNotify s;
    s.set_sceneid(mainplayer.current_location.sceneid); s.set_scenetime(mainplayer.game_time);
    mainconn.send_packet(&s);
}
static void help() {
    sloppy_log("player show | avatar | set <uid|nickname|avatar|level|exp|mora|primogems> <value>");
    sloppy_log("character list [all] | info <id> | unlock <id|all> | level <id> <1..90> | depot <id> <depot> | reset <id> | remove <id>");
    sloppy_log("team show | set <avatar_id> [avatar_id...] (1-4)");
    sloppy_log("inventory list [item_id] | give <item_id> [count] | remove <item_id> [count]");
    sloppy_log("world pos | warp <x> <y> <z> [scene] | scene <scene_id> | time <HH:MM> | weather <gadget_id> <key> <value>");
    sloppy_log("spawn <monster|npc|gadget> <id> [count] | spawn list | spawn remove <entity_id> | spawn clear");
    sloppy_log("quest list | set <quest_id> <state 0..6> | remove <quest_id>");
    sloppy_log("combat show | set <hp|attack|defense|stamina> <value> | hit <entity_id> <damage> | heal <entity_id> <hp> | ai <entity_id> <on|off> | defeat <entity_id>");
    sloppy_log("snapshot list | create <name> | restore <name> | undo");
    sloppy_log("server status | packetlog <on|off> | reload | save | doctor");
    sloppy_log("script run <name> (scripts/<name>.txt); stop; help");
    sloppy_log("id categories|search <term> [table]|show <table> <id>; profile list|create|use|remove <name>");
    sloppy_log("alias list|set <name> <command...>|run <name>|show <name>|remove <name>");
    sloppy_log("rescue [safe|start|status]; dungeon list|info|enter|leave|restart; model search <name>");
    sloppy_log("photo preset <sunrise|noon|sunset|night> | look <x> <y> <z> <sec> | end");
    sloppy_log("entity nearby [radius] [type] | inspect|watch|unwatch|remove <entity_id> | move <entity_id> <x> <y> <z>");
    sloppy_log("variant list | inspect <avatar_id> | compare <id> <id> | apply <id> <depot> | save|load <id> <preset>");
    sloppy_log("debug status | start <name> | stop | follow on|off | events [limit] | report <name> | clear");
    sloppy_log("ai list | inspect|freeze|resume|clear <entity_id> | mode <entity_id> <native|passive|guard|aggressive|frozen> | detection <id> <radius>");
    sloppy_log("battle create <name> | enemy add <monster_id> <count> | start | stats | stop | reset");
    sloppy_log("dialogue inspect <talk_id> | offer <npc_entity_id> <talk_id> | clear <npc_entity_id>");
    sloppy_log("cutscene inspect|check <cutscene_id> | look <x> <y> <z> <seconds> | end");
    sloppy_log("event create|add|show|validate|run|stop|list|status ... (wait seconds N, wait enemies_dead)");
    sloppy_log("mail list | show <id> | send <draft_name> | delete <id>");
    sloppy_log("play project <name> [zero_based_stage] | scene|quest|dungeon|event <id> | dialogue <talk_id> <npc_entity_id>");
    sloppy_log("play status | pause | resume | skip | stop | reset; cutscene playback is UNAVAILABLE");
}
static void player(const std::vector<std::string> &a) {
    if (a.size()==1 && a[0]=="avatar") {
        auto it=exceloutput::avatar_datas.find(sloppy_cfg.player_profile_avatar_id);
        const char *icon=it==exceloutput::avatar_datas.end()?"auto":it->second.profile_icon.c_str();
        sloppy_log("profile_avatar_id=%d icon=%s (server preference only; client portrait not implemented)",
            sloppy_cfg.player_profile_avatar_id,icon);
        return;
    }
    if (a.empty() || a[0]=="show") {
        sloppy_log("UID=%d nickname=%s rank=%d exp=%d mora=%d gems=%d avatars=%zu items=%zu profile_avatar_id=%d",
            sloppy_cfg.player_uid,sloppy_cfg.player_nickname.c_str(), mainplayer.adventure_rank,
            mainplayer.adventure_exp, mainplayer.mora, mainplayer.primogems,
            mainplayer.avatars.size(),mainplayer.items.size(),sloppy_cfg.player_profile_avatar_id); return;
    }
    need(a,3,"player set <field> <value>");
    if (a[0]!="set") throw std::runtime_error("expected player set/show");
    auto key=a[1];
    if (key=="nickname") {
        std::string nick=a[2];
        for (size_t i=3;i<a.size();++i) nick += " " + a[i];
        if (nick.empty() || nick.size()>54 || nick.find('\n')!=std::string::npos || nick.find('\r')!=std::string::npos)
            throw std::runtime_error("nickname must be 1..54 UTF-8 bytes without newlines");
        update_config("player","nickname",nick);
        sloppy_log("nickname saved; restart server for login/dispatch to use it"); return;
    }
    if (key=="avatar" || key=="profile_avatar_id") {
        int id=integer(a[2],0,INT32_MAX-1);
        if (id) {
            auto it=exceloutput::avatar_datas.find(id);
            if (it==exceloutput::avatar_datas.end() || it->second.profile_icon.empty())
                throw std::runtime_error("avatar has no CBT1 profile icon in AvatarData.tsv");
        }
        update_config("player","profile_avatar_id",std::to_string(id));
        sloppy_cfg.player_profile_avatar_id=id;
        sloppy_log("profile_avatar_id=%d saved; server preference only, CBT1 client portrait not implemented",id);
        return;
    }
    if (key=="uid") {
        int uid=integer(a[2],1,INT32_MAX-1);
        update_config("player","uid",std::to_string(uid));
        sloppy_log("UID saved; restart the server to apply it"); return;
    }
    int value=integer(a[2],key=="level"?1:0,key=="level"?999:INT32_MAX-1);
    if (key!="level" && key!="exp" && key!="mora" && key!="primogems") throw std::runtime_error("unknown player field");
    backup_undo();
    if (key=="level") mainplayer.adventure_rank=value;
    else if (key=="exp") mainplayer.adventure_exp=value;
    else if (key=="mora") mainplayer.mora=value;
    else if (key=="primogems") mainplayer.primogems=value;
    else throw std::runtime_error("unknown player field");
    sync_props(); save_now(); sloppy_log("player %s=%d",key.c_str(),value);
}
static void character(const std::vector<std::string> &a) {
    if (a.empty() || a[0]=="list") {
        bool all=a.size()>1 && a[1]=="all";
        std::vector<int> ids;
        for (const auto &e : exceloutput::avatar_datas)
            if (all || mainplayer.avatars_by_id_ref.count(e.first)) ids.push_back(e.first);
        std::sort(ids.begin(),ids.end());
        for (auto id : ids) sloppy_log("%d %s",id,mainplayer.avatars_by_id_ref.count(id)?"unlocked":"locked");
        sloppy_log("shown %zu / total %zu",ids.size(),exceloutput::avatar_datas.size()); return;
    }
    need(a,2,"character <info|unlock|level|depot|remove> <avatar_id> [value]");
    if (a[0]=="unlock" && a[1]=="all") {
        int count=0; backup_undo();
        std::vector<int> ids; for (const auto &e:exceloutput::avatar_datas) ids.push_back(e.first);
        std::sort(ids.begin(),ids.end());
        for (int id : ids) if (!mainplayer.avatars_by_id_ref.count(id)) {
            auto *avatar=mainplayer.add_avatar(id);
            sync_item(mainplayer.items.at(avatar->weapon_guid)); sync_avatar(*avatar); ++count;
        }
        save_now(); sloppy_log("unlocked %d characters",count); return;
    }
    int id=integer(a[1],1,INT32_MAX-1);
    if (!exceloutput::avatar_datas.count(id)) throw std::runtime_error("avatar ID is not in CBT1 data");
    if (a[0]=="info") {
        auto &meta=exceloutput::avatar_datas.at(id);
        sloppy_log("avatar=%d depot=%d initial_weapon=%d unlocked=%s",id,meta.skill_depot_id,meta.initial_weapon_id,mainplayer.avatars_by_id_ref.count(id)?"yes":"no");
        if (mainplayer.avatars_by_id_ref.count(id)) {
            auto *p=mainplayer.get_avatar_by_avatar_id(id);
            sloppy_log("guid=%d level=%d depot=%d",p->avatar_guid,p->level,p->skill_depot_id);
        } return;
    }
    if (a[0]=="unlock") {
        if (mainplayer.avatars_by_id_ref.count(id)) throw std::runtime_error("character already unlocked");
        backup_undo(); auto *avatar=mainplayer.add_avatar(id);
        sync_item(mainplayer.items.at(avatar->weapon_guid)); sync_avatar(*avatar);
        save_now(); return;
    }
    if (!mainplayer.avatars_by_id_ref.count(id)) throw std::runtime_error("unlock this avatar first");
    auto *avatar=mainplayer.get_avatar_by_avatar_id(id);
    if (a[0]=="level") {
        need(a,3,"character level <id> <1..90>");
        int level=integer(a[2],1,90); backup_undo();
        avatar->level=level; avatar->exp=0; update_avatar_props(*avatar); save_now(); return;
    }
    if (a[0]=="depot") {
        need(a,3,"character depot <id> <depot_id>");
        int depot=integer(a[2],1,INT32_MAX-1);
        if (!exceloutput::avatar_skill_depot_datas.count(depot)) throw std::runtime_error("unknown skill depot");
        backup_undo(); avatar->skill_depot_id=depot; avatar->recalc_talent_ids();
        sync_depot(*avatar); save_now(); return;
    }
    if (a[0]=="reset") {
        backup_undo();
        const auto &meta=exceloutput::avatar_datas.at(id);
        avatar->level=1; avatar->exp=0; avatar->promote_level=0;
        avatar->skill_depot_id=meta.skill_depot_id;
        avatar->recalc_talent_ids();
        update_avatar_props(*avatar);sync_depot(*avatar);
        save_now();sloppy_log("character %d reset to base level and skill depot",id);return;
    }
    if (a[0]=="remove") {
        offline_required();
        if (std::find(mainplayer.team_avatars.begin(),mainplayer.team_avatars.end(),avatar->avatar_guid)!=mainplayer.team_avatars.end())
            throw std::runtime_error("cannot remove an avatar in your team");
        backup_undo();
        if (sloppy_cfg.give_all_avatars) {
            update_config("defaults","give_all_avatars","no");
            sloppy_cfg.give_all_avatars=false;
        }
        mainplayer.avatars_by_id_ref.erase(id);
        for (auto it=mainplayer.equips_ref.begin();it!=mainplayer.equips_ref.end();) {
            if (it->second==avatar->avatar_guid) it=mainplayer.equips_ref.erase(it); else ++it;
        }
        mainplayer.avatars.erase(avatar->avatar_guid);
        save_now(); return;
    }
    throw std::runtime_error("unknown character command");
}
static void team(const std::vector<std::string> &a) {
    if (a.empty() || a[0]=="show") {
        for (int guid : mainplayer.team_avatars) {
            const auto &v=mainplayer.avatars.at(guid);
            sloppy_log("%d (guid %d)%s",v.avatar_id,guid,guid==mainplayer.team_current_avatar_guid?" active":"");
        } return;
    }
    if (a[0]!="set" || a.size()<2 || a.size()>5) throw std::runtime_error("usage: team set <avatar_id> [id] [id] [id]");
    std::vector<int> ids; std::unordered_set<int> seen;
    for (size_t i=1;i<a.size();++i) {
        int id=integer(a[i],1,INT32_MAX-1);
        if (!mainplayer.avatars_by_id_ref.count(id) || !seen.insert(id).second) throw std::runtime_error("team avatar locked or duplicate");
        ids.push_back(mainplayer.avatars_by_id_ref.at(id));
    }
    backup_undo();
    int old=mainplayer.team_current_avatar_guid;
    mainplayer.team_avatars=ids; sync_team();
    if (std::find(ids.begin(),ids.end(),old)==ids.end()) {
        if (online() && mainplayer.current_scene_load_state==SceneLoadState::DONE) mainplayer.switch_avatar(ids.front());
        else mainplayer.team_current_avatar_guid=ids.front();
    }
    save_now();
}
static void inventory(const std::vector<std::string> &a) {
    if (a.empty() || a[0]=="list") {
        int filter=(a.size()>1 ? integer(a[1],1,INT32_MAX-1):0);
        std::vector<int> keys;
        for (const auto &e:mainplayer.items) if (!filter || e.second.item_id==filter) keys.push_back(e.first);
        std::sort(keys.begin(),keys.end());
        for (size_t i=0;i<keys.size() && i<150;++i) {
            const auto &it=mainplayer.items.at(keys[i]);
            sloppy_log("item=%d guid=%d count=%d",it.item_id,it.guid,it.material.count);
        }
        sloppy_log("matched %zu item stacks%s",keys.size(),keys.size()>150?" (first 150 shown)":""); return;
    }
    need(a,2,"inventory <give|remove> <item_id> [count]");
    int id=integer(a[1],1,INT32_MAX-1);
    int count=a.size()>2?integer(a[2],1,1000000):1;
    auto excel=exceloutput::item_datas.find(id);
    if (excel==exceloutput::item_datas.end()) throw std::runtime_error("item is not in CBT1 resources");
    if (a[0]=="give") {
        if (excel->second.type!=ItemType::ITEM_MATERIAL && excel->second.type!=ItemType::ITEM_WEAPON && excel->second.type!=ItemType::ITEM_RELIQUARY) throw std::runtime_error("unsupported item type");
        if (mainplayer.items.size()+static_cast<size_t>(count)>100000 && excel->second.type!=ItemType::ITEM_MATERIAL)
            throw std::runtime_error("inventory limit reached");
        if (excel->second.type==ItemType::ITEM_MATERIAL) {
            for (const auto &e:mainplayer.items) if (e.second.item_id==id && e.second.material.count>INT32_MAX-1-count)
                throw std::runtime_error("stack overflow");
        }
        backup_undo();
        if (excel->second.type==ItemType::ITEM_MATERIAL) {
            for (auto &entry:mainplayer.items) if (entry.second.item_id==id) {
                auto &it=entry.second;
                if (it.material.count>INT32_MAX-1-count) throw std::runtime_error("stack overflow");
                it.material.count+=count; sync_item(it); save_now(); return;
            }
            auto *item=mainplayer.add_item(id); item->material.count=count; sync_item(*item);
        } else if (excel->second.type==ItemType::ITEM_WEAPON || excel->second.type==ItemType::ITEM_RELIQUARY) {
            for (int i=0;i<count;++i) { auto *item=mainplayer.add_item(id); sync_item(*item); }
        } else throw std::runtime_error("unsupported item type");
        save_now(); return;
    }
    if (a[0]=="remove") {
        if (excel->second.type!=ItemType::ITEM_MATERIAL) throw std::runtime_error("only materials can be removed safely");
        for (auto it=mainplayer.items.begin();it!=mainplayer.items.end();++it) if (it->second.item_id==id) {
            if (count>it->second.material.count) throw std::runtime_error("insufficient items");
            backup_undo(); it->second.material.count-=count;
            if (it->second.material.count==0) { int guid=it->first; mainplayer.items.erase(it); sync_item_remove(guid); }
            else sync_item(it->second);
            save_now(); return;
        }
        throw std::runtime_error("no matching item stack");
    }
    throw std::runtime_error("unknown inventory command");
}
static void world(const std::vector<std::string> &a) {
    if (a.empty() || a[0]=="pos") {
        const auto &l=mainplayer.current_location;
        sloppy_log("scene=%d position=%.3f %.3f %.3f time=%02d:%02d",l.sceneid,l.pos.x,l.pos.y,l.pos.z, mainplayer.game_time/3600, (mainplayer.game_time/60)%60);return;
    }
    if (a[0]=="time") {
        need(a,2,"world time HH:MM");
        size_t colon=a[1].find(':');
        if (colon==std::string::npos) throw std::runtime_error("use HH:MM");
        int hh=integer(a[1].substr(0,colon),0,23),mm=integer(a[1].substr(colon+1),0,59);
        backup_undo(); mainplayer.game_time=hh*3600+mm*60;
        sync_time(); save_now(); return;
    }
    if (a[0]=="weather") {
        need(a,4,"world weather <weather_gadget_id> <value_key> <value>");
        if (!online()) throw std::runtime_error("world weather requires connected client");
        int gadget=integer(a[1],1,INT32_MAX-1);
        int key=integer(a[2],0,INT32_MAX-1);
        if(a[3].empty()||a[3].size()>100) throw std::runtime_error("invalid weather value");
        SceneAreaWeatherNotify n;
        n.set_weathergadgetid(gadget);
        (*n.mutable_weathervaluemap())[key]=a[3];
        mainconn.send_packet(&n);
        sloppy_log("weather area packet sent; IDs must match the client's scene mapping");return;
    }
    if (a[0]=="warp") {
        need(a,4,"world warp x y z [scene_id]");
        Vec3f pos(floating(a[1]),floating(a[2]),floating(a[3]));
        int id=a.size()>4?integer(a[4],1,INT32_MAX-1):mainplayer.current_location.sceneid;
        if (!exceloutput::scene_datas.count(id) || !binoutput::scene_points.count(id)) throw std::runtime_error("unknown scene");
        backup_undo();
        if (online()) mainplayer.enter_scene(id,pos,Vec3f());
        else { mainplayer.current_location.sceneid=id; mainplayer.current_location.pos=pos; mainplayer.safe_location=mainplayer.current_location; }
        save_now();return;
    }
    if (a[0]=="scene") {
        need(a,2,"world scene <id>");
        int id=integer(a[1],1,INT32_MAX-1);
        if (!exceloutput::scene_datas.count(id)||!binoutput::scene_points.count(id)) throw std::runtime_error("unknown scene");
        backup_undo();
        if (online()) mainplayer.enter_scene_spawn(id);
        else {
            auto *scene=&binoutput::scene_points.at(id);
            if (scene->points.empty()) throw std::runtime_error("no spawn point in scene");
            mainplayer.current_location.sceneid=id; mainplayer.current_location.pos=scene->points.begin()->second.pos;
            mainplayer.safe_location=mainplayer.current_location;
        }
        save_now();return;
    }
    throw std::runtime_error("unknown world command");
}
static void spawn(const std::vector<std::string> &a) {
    if (a.empty() || a[0]=="list") {
        for (const auto &e:mainplayer.scene_entities) {
            const auto &o=e.second;
            if (o.belong_group_id!=0) continue;
            int id=o.entity_type==ProtEntityType::PROT_ENTITY_MONSTER?o.monster()->monster_id:
                o.entity_type==ProtEntityType::PROT_ENTITY_NPC?o.npc()->npc_id:
                o.entity_type==ProtEntityType::PROT_ENTITY_GADGET?o.gadget()->gadget_id:0;
            sloppy_log("entity=%d kind=%d id=%d",e.first,o.entity_type,id);
        } return;
    }
    if (!online() || mainplayer.current_scene_load_state!=SceneLoadState::DONE)
        throw std::runtime_error("spawn requires a connected player in a loaded scene");
    if (a[0]=="clear") {
        int count=0;
        for (auto &e:mainplayer.scene_entities) if (e.second.belong_group_id==0) {e.second.alive=false; ++count;}
        mainplayer.scene_flush_entities(); sloppy_log("removed %d manually spawned entities",count); return;
    }
    if (a[0]=="remove") {
        need(a,2,"spawn remove <entity_id>");
        int id=integer(a[1],1,INT32_MAX-1);
        auto it=mainplayer.scene_entities.find(id);
        if (it==mainplayer.scene_entities.end() || it->second.belong_group_id!=0) throw std::runtime_error("not a manually spawned entity");
        mainplayer.scene_despawn_entity(id);mainplayer.scene_flush_entities();return;
    }
    need(a,2,"spawn monster|npc|gadget <id> [count]");
    int id=integer(a[1],1,INT32_MAX-1),count=a.size()>2?integer(a[2],1,25):1;
    if ((a[0]=="monster"&&!exceloutput::monster_datas.count(id))||
        (a[0]=="npc"&&!exceloutput::npc_datas.count(id))||
        (a[0]=="gadget"&&!exceloutput::gadget_datas.count(id))) throw std::runtime_error("unknown entity ID");
    if (mainplayer.scene_entities.size()+count>2000) throw std::runtime_error("scene entity capacity exceeded");
    for (int i=0;i<count;++i) {
        YSRuntimeEntity *entity;
        if (a[0]=="monster") entity=mainplayer.scene_spawn_monster(id);
        else if (a[0]=="npc") entity=mainplayer.scene_spawn_npc(id);
        else if (a[0]=="gadget") entity=mainplayer.scene_spawn_gadget(id);
        else throw std::runtime_error("expected monster, npc or gadget");
        entity->pos=mainplayer.current_location.pos;
        entity->pos.x+=2.0f+2.0f*(i%5);
        entity->pos.z+=2.0f+2.0f*(i/5);
        sloppy_log("spawned entity=%d type=%s id=%d",entity->runtime_entity_id,a[0].c_str(),id);
    }
    mainplayer.scene_flush_entities();
}
static void quest(const std::vector<std::string> &a) {
    if (a.empty() || a[0]=="list") {
        for (auto &e:mainplayer.quest_states) sloppy_log("quest=%d state=%d",e.first,e.second);
        sloppy_log("quests stored=%zu (quest scripts are not emulated)",mainplayer.quest_states.size());return;
    }
    need(a,2,"quest set <id> <state> | quest remove <id>");
    int id=integer(a[1],1,INT32_MAX-1);
    if (a[0]=="set") {
        need(a,3,"quest set <id> <state 0..6>");
        int state=integer(a[2],0,6);backup_undo(); mainplayer.quest_states[id]=state;
        sync_quest(id,state);save_now();return;
    }
    if (a[0]=="remove") {
        if (!mainplayer.quest_states.count(id)) throw std::runtime_error("quest not registered");
        backup_undo(); mainplayer.quest_states.erase(id);
        if (online()) { QuestDelNotify n; n.set_questid(id); mainconn.send_packet(&n); }
        save_now();return;
    }
    throw std::runtime_error("unknown quest command");
}
static void combat(const std::vector<std::string> &a) {
    if (a.empty() || a[0]=="show") {
        sloppy_log("hp=%.1f attack=%.1f defense=%.1f stamina=%d (shared sandbox stats)",sloppy_cfg.hp,sloppy_cfg.attack,sloppy_cfg.defense,sloppy_cfg.stamina); return;
    }
    if (a[0]=="set") {
        need(a,3,"combat set <hp|attack|defense|stamina> <value>");
        std::string key=a[1]; float v=floating(a[2]);
        if (v<=0 || v>1000000) throw std::runtime_error("stat outside range 1..1000000");
        if (key=="hp") sloppy_cfg.hp=v;
        else if (key=="attack") sloppy_cfg.attack=v;
        else if (key=="defense") sloppy_cfg.defense=v;
        else if (key=="stamina") sloppy_cfg.stamina=integer(a[2],1,1000000);
        else throw std::runtime_error("unknown stat");
        update_config("stats",key,a[2]); sync_fight();sync_props();
        sloppy_log("stat updated; combat scripting remains client-dependent");return;
    }
    if (a[0]=="hit" || a[0]=="heal") {
        need(a,3,"combat hit|heal <monster_entity_id> <amount>");
        if (!online()) throw std::runtime_error("no player connected");
        int id=integer(a[1],1,INT32_MAX-1);
        float amount=floating(a[2]);
        if (amount<=0) throw std::runtime_error("amount must be positive");
        auto it=mainplayer.scene_entities.find(id);
        if (it==mainplayer.scene_entities.end() || it->second.entity_type!=ProtEntityType::PROT_ENTITY_MONSTER)
            throw std::runtime_error("entity is not a monster");
        auto &m=it->second;
        m.current_hp=std::max(0.0f,std::min(m.max_hp,m.current_hp+(a[0]=="heal"?amount:-amount)));
        if(a[0]=="hit") devtools::on_damage(id,amount);
        EntityFightPropUpdateNotify n;
        n.set_entityid(id);
        (*n.mutable_fightpropmap())[FightPropType::FIGHT_PROP_CUR_HP]=m.current_hp;
        mainconn.send_packet(&n);
        sloppy_log("monster %d HP %.1f / %.1f",id,m.current_hp,m.max_hp);
        if (m.current_hp<=0) {mainplayer.scene_despawn_entity(id);mainplayer.scene_flush_entities();}
        return;
    }
    if (a[0]=="ai") {
        need(a,3,"combat ai <monster_entity_id> <on|off>");
        if (!online()) throw std::runtime_error("no player connected");
        int id=integer(a[1],1,INT32_MAX-1);
        auto it=mainplayer.scene_entities.find(id);
        if (it==mainplayer.scene_entities.end() || it->second.entity_type!=ProtEntityType::PROT_ENTITY_MONSTER)
            throw std::runtime_error("entity is not a monster");
        if (a[2]!="on" && a[2]!="off") throw std::runtime_error("expected on/off");
        MonsterForceAiNotify n;
        n.set_monsterentityid(id); n.set_isopen(a[2]=="on");
        mainconn.send_packet(&n);
        sloppy_log("AI toggle packet sent to client");return;
    }
    if (a[0]=="defeat") {
        need(a,2,"combat defeat <monster_entity_id>");
        if (!online()) throw std::runtime_error("no player connected");
        int id=integer(a[1],1,INT32_MAX-1);
        auto it=mainplayer.scene_entities.find(id);
        if (it==mainplayer.scene_entities.end() || it->second.entity_type!=ProtEntityType::PROT_ENTITY_MONSTER)
            throw std::runtime_error("entity is not a monster");
        mainplayer.scene_despawn_entity(id);mainplayer.scene_flush_entities();return;
    }
    throw std::runtime_error("unknown combat command");
}
static void snapshot(const std::vector<std::string> &a) {
    if (a.empty() || a[0]=="list") {
        auto dir=snapshots_dir();if (!fs::is_directory(dir)) return;
        for (const auto &e:fs::directory_iterator(dir)) if (e.is_regular_file() && e.path().extension()==".json")
            sloppy_log("%s",e.path().stem().string().c_str());return;
    }
    if (a[0]=="undo") {restore_snapshot("_undo");return;}
    need(a,2,"snapshot create|restore <name>");
    if (a[0]=="create") {
        if (fs::exists(snapshot_path(a[1]))) throw std::runtime_error("snapshot already exists; choose a new name");
        create_snapshot(a[1]);sloppy_log("snapshot %s created",a[1].c_str());return;
    }
    if (a[0]=="restore") {restore_snapshot(a[1]);sloppy_log("snapshot %s restored",a[1].c_str());return;}
    throw std::runtime_error("unknown snapshot command");
}
static void server(const std::vector<std::string> &a) {
    if (a.empty() || a[0]=="status") {
        sloppy_log("online=%s UID=%d scene=%d avatars=%zu items=%zu entities=%zu packetlog=%s",
            online()?"yes":"no",sloppy_cfg.player_uid,mainplayer.current_location.sceneid,
            mainplayer.avatars.size(),mainplayer.items.size(),mainplayer.scene_entities.size(),
            dont_log_cmds.empty()?"all":"filtered");return;
    }
    if (a[0]=="save") {save_now();return;}
    if (a[0]=="packetlog") {
        need(a,2,"server packetlog on|off");
        if (a[1]=="on") dont_log_cmds.clear();
        else if (a[1]=="off") dont_log_cmds={CMD_ID_PingReq,CMD_ID_SceneEntityMoveReq,CMD_ID_EvtAnimatorParameterNotify,CMD_ID_EntityForceSyncReq,CMD_ID_SceneAvatarStaminaStepReq,CMD_ID_EvtFaceToDirNotify,CMD_ID_EvtAvatarUpdateFocusNotify,CMD_ID_AbilityInvocationsNotify,CMD_ID_AbilityInvocationFixedNotify,CMD_ID_ClientAbilityInitFinishNotify,CMD_ID_PingRsp,CMD_ID_PlayerStoreNotify,CMD_ID_EvtSetAttackTargetNotify,CMD_ID_EvtBeingHitNotify,CMD_ID_EvtEntityRenderersChangedNotify,CMD_ID_SceneEntityDrownReq};
        else throw std::runtime_error("expected on/off");
        sloppy_log("packet filter updated");return;
    }
    if (a[0]=="reload") {
        SloppyCfg old=sloppy_cfg;
        if (sloppy_load_config_file(fs::exists("sloppy.cfg")?"sloppy.cfg":"soggy.cfg")!=0) {sloppy_cfg=old;throw std::runtime_error("configuration invalid");}
        if (sloppy_cfg.player_uid!=old.player_uid || sloppy_cfg.player_nickname!=old.player_nickname ||
            sloppy_cfg.game_bind_addr!=old.game_bind_addr || sloppy_cfg.game_bind_port!=old.game_bind_port ||
            sloppy_cfg.dispatch_bind_addr!=old.dispatch_bind_addr || sloppy_cfg.dispatch_bind_port!=old.dispatch_bind_port ||
            sloppy_cfg.save_directory!=old.save_directory || sloppy_cfg.game_max_clients!=old.game_max_clients) {
            sloppy_cfg=old;
            throw std::runtime_error("network, identity and save-directory changes require restart");
        }
        sync_fight();sync_props();sloppy_log("runtime settings reloaded");return;
    }
    if (a[0]=="doctor") {
        sloppy_log("CBT1 data: avatars=%zu items=%zu monsters=%zu npcs=%zu gadgets=%zu scenes=%zu",
            exceloutput::avatar_datas.size(),exceloutput::item_datas.size(),exceloutput::monster_datas.size(),exceloutput::npc_datas.size(),exceloutput::gadget_datas.size(),exceloutput::scene_datas.size());
        bool ok=true;
        for (auto &e:mainplayer.avatars) {
            if (!mainplayer.items.count(e.second.weapon_guid)) {ok=false;sloppy_log("broken avatar weapon guid=%d",e.second.weapon_guid);}
        }
        sloppy_log("profile integrity: %s",ok?"basic checks passed":"failed");return;
    }
    throw std::runtime_error("unknown server command");
}
static void script(const std::vector<std::string> &a);
static thread_local int script_depth=0;
static void script(const std::vector<std::string> &a) {
    need(a,2,"script run <name>");
    if (a[0]!="run") throw std::runtime_error("expected script run");
    if (script_depth!=0) throw std::runtime_error("nested scripts disabled");
    std::string name=a[1];
    if (name.empty()||name.size()>64||!std::all_of(name.begin(),name.end(),[](unsigned char c){return std::isalnum(c)||c=='-'||c=='_';}))
        throw std::runtime_error("invalid script name");
    auto path=fs::path("scripts")/(name+".txt");
    std::ifstream in(path);
    if (!in) throw std::runtime_error("script not found in scripts/");
    std::vector<std::string> lines;
    std::string line;
    while (std::getline(in,line)) {
        if (lines.size()>=200 || line.size()>512) throw std::runtime_error("script too long");
        lines.push_back(line);
    }
    struct Guard {Guard(){++script_depth;}~Guard(){--script_depth;}} guard;
    for (const auto &cmd:lines) {
        if (cmd.empty() || cmd[0]=='#') continue;
        sloppy_log("script> %s",cmd.c_str()); execute_repl_line(cmd);
    }
}
static void dispatch(std::string label, std::vector<std::string> args) {
    auto a=tokens(args);
    try {
        if (label=="player") player(a);
        else if (label=="character") character(a);
        else if (label=="team") team(a);
        else if (label=="inventory") inventory(a);
        else if (label=="world") world(a);
        else if (label=="spawn") spawn(a);
        else if (label=="quest") quest(a);
        else if (label=="combat") combat(a);
        else if (label=="snapshot") snapshot(a);
        else if (label=="server") server(a);
        else if (label=="script") script(a);
    } catch (const std::exception &ex) {
        command_error(ex.what());
        sloppy_log("%s: %s",label.c_str(),ex.what());
    }
}
}

void register_console_extensions() {
    for (auto name : {"player","character","team","inventory","world","spawn","quest","combat","snapshot","server","script"})
        rlcmd_add_no_target(name, console_ext::dispatch);
}
