namespace devtools {
namespace fs = std::filesystem;
using Args = std::vector<std::string>;
using Clock = std::chrono::steady_clock;

static std::deque<std::string> trace;
static bool trace_enabled = false;
static bool trace_follow = false;
static std::string trace_name;
static std::set<int> watch_entities;
static std::unordered_map<int, float> battle_damage;
static std::unordered_map<int, float> ai_detection;
static std::unordered_map<int, std::string> ai_modes;
static std::unordered_map<int, bool> ai_alerted;
static std::vector<std::string> event_commands;
static std::string event_name;
static size_t event_pc = 0;
static bool event_running = false;
static std::set<int> event_entities;
static Clock::time_point event_delay_until;
static bool event_waiting = false;
static std::string event_wait_kind;
static std::string active_battle;
static std::vector<std::pair<int,int>> battle_enemies;
static std::set<int> battle_entities;
static Clock::time_point battle_started;

static bool valid_name(const std::string &s) {
    return !s.empty() && s.size()<=48 && std::all_of(s.begin(),s.end(),[](unsigned char c) {
        return (c>='a'&&c<='z') || (c>='A'&&c<='Z') || (c>='0'&&c<='9') || c=='_' || c=='-';
    });
}
static int num(const std::string &s, int min=0, int max=INT32_MAX-1) {return console_ext::integer(s,min,max);}
static void require_args(const Args &a, size_t n, const char *syntax) {console_ext::need(a,n,syntax);}
static bool connected() {return console_ext::online() && mainplayer.current_scene_load_state==SceneLoadState::DONE;}
static void loaded() {if(!connected()) throw std::runtime_error("requires a connected client with a loaded scene");}
static std::string kind(const YSRuntimeEntity &e) {
    if (e.entity_type==ProtEntityType::PROT_ENTITY_MONSTER) return "monster";
    if (e.entity_type==ProtEntityType::PROT_ENTITY_NPC) return "npc";
    if (e.entity_type==ProtEntityType::PROT_ENTITY_GADGET) return "gadget";
    return "unknown";
}
static int data_id(const YSRuntimeEntity &e) {
    if (e.entity_type==ProtEntityType::PROT_ENTITY_MONSTER) return e.monster()->monster_id;
    if (e.entity_type==ProtEntityType::PROT_ENTITY_NPC) return e.npc()->npc_id;
    if (e.entity_type==ProtEntityType::PROT_ENTITY_GADGET) return e.gadget()->gadget_id;
    return 0;
}
static float devtools_distance(const Vec3f &a,const Vec3f &b) {
    auto x=a.x-b.x,y=a.y-b.y,z=a.z-b.z;
    return std::sqrt(x*x+y*y+z*z);
}
static YSRuntimeEntity &get_entity(int id) {
    auto it=mainplayer.scene_entities.find(id);
    if(it==mainplayer.scene_entities.end() || !it->second.alive) throw std::runtime_error("entity not found in current scene");
    return it->second;
}
void record(const std::string &group, const std::string &message) {
    if(!trace_enabled && !trace_follow) return;
    auto now=std::chrono::system_clock::to_time_t(std::chrono::system_clock::now());
    std::tm stamp{};
#ifdef _WIN32
    localtime_s(&stamp,&now);
#else
    localtime_r(&now,&stamp);
#endif
    char timestamp[32]; std::strftime(timestamp,sizeof(timestamp),"%H:%M:%S",&stamp);
    std::string line=std::string(timestamp)+" ["+group+"] "+message;
    if(trace.size()>=4000) trace.pop_front();
    trace.push_back(line);
    if(trace_follow) sloppy_log("%s",line.c_str());
}
void on_packet(const char *direction, const std::string &name, unsigned short id) {
    if(!trace_enabled && !trace_follow) return;
    if(name=="PingReq" || name=="PingRsp" || name=="SceneEntityMoveReq") return;
    record("packet",std::string(direction)+" "+std::to_string(id)+" "+name);
}
void on_entity(const char *action,int id) {
    if(watch_entities.count(id)) sloppy_log("[entity %d] %s",id,action);
    record("entity",std::string(action)+" id="+std::to_string(id));
    if(std::string(action)=="disappear") watch_entities.erase(id);
}
void on_damage(int entity_id,float damage) {
    if(battle_entities.count(entity_id) && damage>0) battle_damage[entity_id]+=damage;
    record("combat","target="+std::to_string(entity_id)+" damage="+std::to_string(damage));
}
static fs::path secure_file(const std::string &dir,const std::string &name,const std::string &extension) {
    if(!valid_name(name)) throw std::runtime_error("invalid name (ASCII letters, digits, _ and - only)");
    return fs::path(sloppy_cfg.save_directory)/dir/(name+extension);
}
static void file_write(const fs::path &file,const std::string &data) {
    fs::create_directories(file.parent_path());
    auto tmp=file; tmp+=".tmp";
    player_save::flush_file(tmp,data);
    player_save::replace_file(tmp,file);
}
static std::vector<std::string> file_lines(const fs::path &path,size_t max_lines=500) {
    std::ifstream file(path);
    if(!file) throw std::runtime_error("file not found: "+path.string());
    std::vector<std::string> lines;
    std::string line;
    while(std::getline(file,line)) {
        if(line.size()>400 || lines.size()>=max_lines) throw std::runtime_error("file exceeds permitted size");
        if(!line.empty()&&line.back()=='\r') line.pop_back();
        lines.push_back(line);
    }
    return lines;
}
static void entity(const Args &a) {
    if(a.empty() || a[0]=="nearby") {
        float radius=a.size()>1?console_ext::floating(a[1]):50.0f;
        if(radius<0 || radius>100000) throw std::runtime_error("radius must be between 0 and 100000");
        std::string filter=a.size()>2?a[2]:"all";
        std::vector<std::pair<float,int>> entries;
        for(const auto &p:mainplayer.scene_entities) if(p.second.alive && (filter=="all" || kind(p.second)==filter)) {
            auto d=devtools_distance(p.second.pos,mainplayer.current_location.pos);
            if(d<=radius) entries.emplace_back(d,p.first);
        }
        std::sort(entries.begin(),entries.end());
        for(size_t i=0;i<entries.size()&&i<100;++i) {
            const auto &e=get_entity(entries[i].second);
            sloppy_log("entity=%d type=%s data=%d group=%d dist=%.1f hp=%.0f/%.0f",entries[i].second,kind(e).c_str(),data_id(e),e.belong_group_id,entries[i].first,e.current_hp,e.max_hp);
        }
        sloppy_log("found=%zu (first 100 shown)",entries.size());return;
    }
    require_args(a,2,"entity <inspect|watch|unwatch|move|remove> <runtime_entity_id> ...");
    int id=num(a[1],1);
    if(a[0]=="unwatch") {watch_entities.erase(id);return;}
    if(a[0]=="watch") {get_entity(id);watch_entities.insert(id);sloppy_log("watching entity %d",id);return;}
    const auto &e=get_entity(id);
    if(a[0]=="inspect") {
        sloppy_log("entity=%d type=%s data_id=%d group=%d alive=%s visible=%s",id,kind(e).c_str(),data_id(e),e.belong_group_id,e.alive?"yes":"no",e.has_sent_appear?"yes":"no");
        sloppy_log("pos=(%.3f %.3f %.3f) rot=(%.3f %.3f %.3f) hp=%.1f/%.1f",e.pos.x,e.pos.y,e.pos.z,e.rot.x,e.rot.y,e.rot.z,e.current_hp,e.max_hp);
        if(e.entity_type==ProtEntityType::PROT_ENTITY_MONSTER) sloppy_log("config=%d weapons=%zu",e.monster()->config_id,e.monster()->weapon_gadget_ids.size());
        if(e.entity_type==ProtEntityType::PROT_ENTITY_GADGET) sloppy_log("config=%d state=%d route=%d",e.gadget()->config_id,static_cast<int>(e.gadget()->gadget_state),e.gadget()->route_id);
        return;
    }
    if(a[0]=="remove") {
        loaded(); if(e.belong_group_id) throw std::runtime_error("group entities cannot be removed by this command");
        mainplayer.scene_despawn_entity(id);mainplayer.scene_flush_entities();
        record("entity","removed "+std::to_string(id));return;
    }
    if(a[0]=="move") {
        loaded();require_args(a,5,"entity move <id> <x> <y> <z>");
        auto &moving=get_entity(id);
        if(moving.belong_group_id!=0) throw std::runtime_error("cannot move scene-script-owned entities");
        Vec3f pos{console_ext::floating(a[2]),console_ext::floating(a[3]),console_ext::floating(a[4])};
        if(moving.has_sent_appear) {
            SceneEntityDisappearNotify gone;
            gone.set_disappeartype(VisionType::VISION_MISS);
            gone.add_entitylist(id);mainconn.send_packet(&gone);
            moving.has_sent_appear=false;
        }
        moving.pos=pos;
        mainplayer.scene_flush_entities();
        record("entity","moved "+std::to_string(id));return;
    }
    throw std::runtime_error("unknown entity command");
}
static void variants(const Args &a) {
    if(a.empty() || a[0]=="list") {
        std::vector<int> ids;
        for(const auto &p:exceloutput::avatar_datas) if(p.second.candidate_skill_depot_ids.size()>1) ids.push_back(p.first);
        std::sort(ids.begin(),ids.end());
        for(auto id:ids) sloppy_log("avatar=%d alternatives=%zu",id,exceloutput::avatar_datas.at(id).candidate_skill_depot_ids.size());
        sloppy_log("characters with multiple candidate depots=%zu",ids.size());return;
    }
    require_args(a,2,"variant <inspect|compare|apply|save|load> <avatar_id> ...");
    int id=num(a[1],1);
    auto found=exceloutput::avatar_datas.find(id);
    if(found==exceloutput::avatar_datas.end()) throw std::runtime_error("unknown avatar ID");
    const auto &v=found->second;
    if(a[0]=="inspect") {
        sloppy_log("avatar=%d base_depot=%d weapon=%d unlocked=%s",id,v.skill_depot_id,v.initial_weapon_id,mainplayer.avatars_by_id_ref.count(id)?"yes":"no");
        for(int depot:v.candidate_skill_depot_ids) {
            auto it=exceloutput::avatar_skill_depot_datas.find(depot);
            sloppy_log("candidate_depot=%d available=%s talent_groups=%zu",depot,it!=exceloutput::avatar_skill_depot_datas.end()?"yes":"no",it==exceloutput::avatar_skill_depot_datas.end()?0:it->second.talent_groups.size());
        }
        if(mainplayer.avatars_by_id_ref.count(id)) sloppy_log("active_depot=%d",mainplayer.get_avatar_by_avatar_id(id)->skill_depot_id);
        return;
    }
    if(a[0]=="compare") {
        require_args(a,3,"variant compare <avatar_id> <avatar_id>");
        int other=num(a[2],1);if(!exceloutput::avatar_datas.count(other)) throw std::runtime_error("unknown comparison avatar");
        const auto &b=exceloutput::avatar_datas.at(other);
        sloppy_log("avatar %d vs %d: base_depot %d/%d initial_weapon %d/%d candidates %zu/%zu",id,other,v.skill_depot_id,b.skill_depot_id,v.initial_weapon_id,b.initial_weapon_id,v.candidate_skill_depot_ids.size(),b.candidate_skill_depot_ids.size());return;
    }
    if(!mainplayer.avatars_by_id_ref.count(id)) throw std::runtime_error("unlock this character first");
    auto *avatar=mainplayer.get_avatar_by_avatar_id(id);
    if(a[0]=="apply") {
        require_args(a,3,"variant apply <avatar_id> <candidate_depot_id>");
        int depot=num(a[2],1);
        if(!exceloutput::avatar_skill_depot_datas.count(depot)) throw std::runtime_error("missing depot definition");
        if(depot!=v.skill_depot_id && std::find(v.candidate_skill_depot_ids.begin(),v.candidate_skill_depot_ids.end(),depot)==v.candidate_skill_depot_ids.end())
            throw std::runtime_error("depot not listed for this character; use character depot for manual experiments");
        console_ext::backup_undo();avatar->skill_depot_id=depot;avatar->recalc_talent_ids();console_ext::sync_depot(*avatar);console_ext::save_now();
        record("avatar","avatar="+std::to_string(id)+" depot="+std::to_string(depot));return;
    }
    if(a[0]=="save") {
        require_args(a,3,"variant save <avatar_id> <preset_name>");
        file_write(secure_file("variants",std::to_string(id)+"_"+a[2],".txt"),std::to_string(id)+" "+std::to_string(avatar->skill_depot_id)+"\n");return;
    }
    if(a[0]=="load") {
        require_args(a,3,"variant load <avatar_id> <preset_name>");
        auto p=file_lines(secure_file("variants",std::to_string(id)+"_"+a[2],".txt"),2);
        if(p.size()!=1) throw std::runtime_error("invalid preset");
        std::istringstream is(p[0]);int saved_id=0,depot=0;
        if(!(is>>saved_id>>depot) || saved_id!=id || !exceloutput::avatar_skill_depot_datas.count(depot)) throw std::runtime_error("preset does not match avatar");
        console_ext::backup_undo();avatar->skill_depot_id=depot;avatar->recalc_talent_ids();console_ext::sync_depot(*avatar);console_ext::save_now();return;
    }
    throw std::runtime_error("unknown variant command");
}
static void debug(const Args &a) {
    if(a.empty() || a[0]=="status") {sloppy_log("recording=%s entries=%zu follow=%s watched=%zu",trace_enabled?"on":"off",trace.size(),trace_follow?"on":"off",watch_entities.size());return;}
    if(a[0]=="start") {require_args(a,2,"debug start <name>");if(!valid_name(a[1])) throw std::runtime_error("invalid session name");trace.clear();trace_name=a[1];trace_enabled=true;record("session","start "+trace_name);return;}
    if(a[0]=="stop") {record("session","stop");trace_enabled=false;sloppy_log("recorded %zu events",trace.size());return;}
    if(a[0]=="follow") {require_args(a,2,"debug follow on|off");if(a[1]!="on"&&a[1]!="off") throw std::runtime_error("expected on or off");trace_follow=a[1]=="on";return;}
    if(a[0]=="clear") {trace.clear();return;}
    if(a[0]=="events") {
        size_t count=a.size()>1?static_cast<size_t>(num(a[1],1,500)):30;
        size_t skip=trace.size()>count?trace.size()-count:0;
        for(size_t i=skip;i<trace.size();++i) sloppy_log("%s",trace[i].c_str());return;
    }
    if(a[0]=="report") {
        require_args(a,2,"debug report <name>");
        auto file=secure_file("logs",a[1],".log");
        std::ostringstream report;
        report << "Sloppy trace\nSession: " << trace_name << "\nEvents: " << trace.size() << "\n";
        for(const auto &v:trace) report << v << '\n';
        file_write(file,report.str());sloppy_log("saved: %s",file.string().c_str());return;
    }
    throw std::runtime_error("unknown debug command");
}
static void send_ai(int id,bool enabled,bool alert=false) {
    if(!connected()) return;
    MonsterForceAiNotify msg;msg.set_monsterentityid(id);msg.set_isopen(enabled);mainconn.send_packet(&msg);
    MonsterForceAlertNotify alert_msg;alert_msg.set_monsterentityid(id);alert_msg.set_isalert(alert);mainconn.send_packet(&alert_msg);
}
static void ai(const Args &a) {
    if(a.empty() || a[0]=="list") {
        for(const auto &p:ai_modes) if(mainplayer.scene_entities.count(p.first)) sloppy_log("entity=%d mode=%s detection=%.1f",p.first,p.second.c_str(),ai_detection.count(p.first)?ai_detection.at(p.first):20.0f);
        return;
    }
    require_args(a,2,"ai <inspect|mode|detection|freeze|resume|clear> <entity_id> [value]");
    int id=num(a[1],1);
    auto &e=get_entity(id);
    if(e.entity_type!=ProtEntityType::PROT_ENTITY_MONSTER) throw std::runtime_error("AI control is available for monsters only");
    auto mode=ai_modes.count(id)?ai_modes.at(id):"native";
    if(a[0]=="inspect") {sloppy_log("entity=%d mode=%s detection=%.1f distance=%.1f",id,mode.c_str(),ai_detection.count(id)?ai_detection.at(id):20.0f,devtools_distance(e.pos,mainplayer.current_location.pos));return;}
    if(a[0]=="detection") {require_args(a,3,"ai detection <id> <radius>");float d=console_ext::floating(a[2]);if(d<1||d>500) throw std::runtime_error("radius must be 1..500");ai_detection[id]=d;return;}
    if(a[0]=="freeze" || a[0]=="resume" || a[0]=="clear") {
        if(a[0]=="clear") {ai_modes.erase(id);ai_detection.erase(id);ai_alerted.erase(id);send_ai(id,true);}
        else {ai_modes[id]=(a[0]=="freeze"?"frozen":"native");send_ai(id,a[0]!="freeze");}
        return;
    }
    if(a[0]=="mode") {
        require_args(a,3,"ai mode <id> <native|passive|guard|aggressive|frozen>");
        std::string target=a[2];
        if(target!="native"&&target!="passive"&&target!="guard"&&target!="aggressive"&&target!="frozen") throw std::runtime_error("unsupported mode");
        ai_modes[id]=target;ai_alerted.erase(id);send_ai(id,target!="frozen"&&target!="passive");return;
    }
    throw std::runtime_error("unknown ai command");
}
static void battle(const Args &a) {
    if(a.empty()||a[0]=="status") {sloppy_log("battle=%s templates=%zu active=%zu",active_battle.c_str(),battle_enemies.size(),battle_entities.size());return;}
    if(a[0]=="create") {require_args(a,2,"battle create <name>");if(!valid_name(a[1])) throw std::runtime_error("invalid battle name");if(!battle_entities.empty()) throw std::runtime_error("stop the current battle first");active_battle=a[1];battle_enemies.clear();battle_damage.clear();return;}
    if(a[0]=="enemy") {
        require_args(a,4,"battle enemy add <monster_id> <count>");
        if(a[1]!="add") throw std::runtime_error("expected enemy add");
        int id=num(a[2],1),count=num(a[3],1,30);
        if(!exceloutput::monster_datas.count(id)) throw std::runtime_error("unknown monster ID");
        if(active_battle.empty() || battle_enemies.size()>=50) throw std::runtime_error("create battle first or too many templates");
        battle_enemies.emplace_back(id,count);return;
    }
    if(a[0]=="start") {
        loaded();if(active_battle.empty()||battle_enemies.empty()) throw std::runtime_error("create a battle and add enemies first");
        if(!battle_entities.empty()) throw std::runtime_error("battle already started");
        size_t total=0;for(const auto &e:battle_enemies) total+=e.second;
        if(mainplayer.scene_entities.size()+total>2000) throw std::runtime_error("too many scene entities");
        int index=0;
        for(const auto &e:battle_enemies) for(int i=0;i<e.second;++i) {
            auto *m=mainplayer.scene_spawn_monster(e.first);
            m->pos=mainplayer.current_location.pos;
            m->pos.x+=6+3*(index%6);m->pos.z+=3*(index/6);index++;
            battle_entities.insert(m->runtime_entity_id);
        }
        battle_started=Clock::now();battle_damage.clear();mainplayer.scene_flush_entities();
        record("battle","started "+active_battle+" enemies="+std::to_string(total));return;
    }
    if(a[0]=="stats") {
        size_t alive=0;double damage=0;
        for(auto id:battle_entities) if(mainplayer.scene_entities.count(id)) ++alive;
        for(const auto &p:battle_damage) damage+=p.second;
        sloppy_log("battle=%s initial=%zu alive=%zu tracked_damage=%.1f",active_battle.c_str(),battle_entities.size(),alive,damage);
        return;
    }
    if(a[0]=="stop"||a[0]=="reset") {
        if(connected()) for(auto id:battle_entities) if(mainplayer.scene_entities.count(id)) mainplayer.scene_despawn_entity(id);
        if(connected()) mainplayer.scene_flush_entities();
        battle_entities.clear();battle_damage.clear();
        if(a[0]=="reset") {loaded();if(active_battle.empty()) throw std::runtime_error("no battle configured");battle({"start"});}
        return;
    }
    throw std::runtime_error("unknown battle command");
}
static std::vector<std::string> tsv_row(const std::string &table,int id) {
    if(table!="TalkData"&&table!="DialogData"&&table!="CutsceneData") throw std::runtime_error("unsupported table");
    auto file=fs::path("resources")/"exceloutput"/(table+".tsv");
    std::ifstream in(file);
    if(!in) throw std::runtime_error("missing table: "+file.string());
    std::string line;
    std::getline(in,line);
    while(std::getline(in,line)) {
        std::istringstream cells(line);
        std::string first;
        if(!std::getline(cells,first,'\t')) continue;
        try {if(num(first,0)!=id) continue;} catch(...) {continue;}
        std::vector<std::string> out{first};
        while(std::getline(cells,first,'\t')) out.push_back(first);
        return out;
    }
    return {};
}
static std::unordered_map<int,int> offered_talk;
void handle_talk(YSConnection *conn,const NpcTalkReq *req) {
    NpcTalkRsp rsp;
    rsp.set_npcentityid(req->npcentityid());
    rsp.set_talktype(req->talktype());
    rsp.set_curtalkid(req->talkid());
    auto it=offered_talk.find(static_cast<int>(req->npcentityid()));
    if(it==offered_talk.end() || it->second!=static_cast<int>(req->talkid())) {
        rsp.set_retcode(Retcode::RET_FAIL);
    } else {
        rsp.set_retcode(Retcode::RET_SUCC);
        if(req->talktype()==NpcTalkType::TALK_FINISH) offered_talk.erase(it);
        record("dialogue","npc="+std::to_string(req->npcentityid())+" talk="+std::to_string(req->talkid()));
    }
    conn->send_packet(&rsp);
}
static void dialogue(const Args &a) {
    if(a.empty()||a[0]=="status") {sloppy_log("offered dialogues=%zu",offered_talk.size());return;}
    require_args(a,2,"dialogue inspect <talk_id> | offer <npc_entity_id> <talk_id> | clear <npc_entity_id>");
    if(a[0]=="inspect") {
        int id=num(a[1],1);auto talk=tsv_row("TalkData",id);
        if(talk.empty()) throw std::runtime_error("talk ID not found");
        sloppy_log("talk=%d columns=%zu",id,talk.size());
        for(size_t i=1;i<talk.size();++i) if(!talk[i].empty()) sloppy_log("  field[%zu]=%s",i,talk[i].c_str());return;
    }
    if(a[0]=="clear") {int id=num(a[1],1);offered_talk.erase(id);return;}
    if(a[0]=="offer") {
        loaded();require_args(a,3,"dialogue offer <npc_entity_id> <talk_id>");
        int entity_id=num(a[1],1),talk_id=num(a[2],1);
        if(get_entity(entity_id).entity_type!=ProtEntityType::PROT_ENTITY_NPC) throw std::runtime_error("entity is not NPC");
        if(tsv_row("TalkData",talk_id).empty()) throw std::runtime_error("talk ID not in CBT1 table");
        offered_talk[entity_id]=talk_id;
        NpcTalkStateNotify notify;
        auto *entry=notify.add_talkinfolist();entry->set_entityid(entity_id);entry->add_talkidlist(talk_id);
        mainconn.send_packet(&notify);
        sloppy_log("talk offered to NPC %d; client playback depends on CBT1 dialogue handlers",entity_id);return;
    }
    throw std::runtime_error("unknown dialogue command");
}
static uint32_t active_cutscene=0;
static void cutscene(const Args &a) {
    if(a.empty()) throw std::runtime_error("cutscene inspect|check <id> | look <x> <y> <z> <seconds> | end");
    if(a[0]!="end") require_args(a,2,"cutscene inspect|check <cutscene_id>");
    if(a[0]=="look") {
        loaded();require_args(a,5,"cutscene look <x> <y> <z> <duration_seconds>");
        Vec3f pos{console_ext::floating(a[1]),console_ext::floating(a[2]),console_ext::floating(a[3])};
        float duration=console_ext::floating(a[4]);if(duration<=0||duration>120) throw std::runtime_error("duration outside 0..120 seconds");
        BeginCameraSceneLookNotify n;pb_make_vector(n.mutable_lookpos(),&pos);n.set_duration(duration);n.set_isforce(true);mainconn.send_packet(&n);return;
    }
    if(a[0]=="end") {loaded();EndCameraSceneLookNotify n;mainconn.send_packet(&n);return;}
    if(a[0]=="stop") {
        loaded();if(!active_cutscene)throw std::runtime_error("no cutscene started by Sloppy");
        CutSceneEndNotify n;n.set_cutsceneid(active_cutscene);n.set_retcode(0);mainconn.send_packet(&n);
        sloppy_log("cutscene end packet sent for id=%u (client playback unverified)",active_cutscene);
        active_cutscene=0;return;
    }
    if(a[0]=="play") {
        loaded();int id=num(a[1],1);auto row=tsv_row("CutsceneData",id);
        if(row.empty())throw std::runtime_error("cutscene ID not found");
        CutSceneBeginNotify n;n.set_cutsceneid(id);n.set_iswaitothers(false);mainconn.send_packet(&n);
        active_cutscene=static_cast<uint32_t>(id);
        sloppy_log("cutscene begin packet sent for id=%d (client playback unverified)",id);return;
    }
    if(a[0]!="inspect"&&a[0]!="check") throw std::runtime_error("cutscene inspect|check|play <id> | stop | look <x> <y> <z> <seconds> | end");
    int id=num(a[1],1);auto row=tsv_row("CutsceneData",id);
    if(row.empty()) throw std::runtime_error("cutscene ID not found");
    sloppy_log("cutscene=%d path=%s",id,row.size()>1?row[1].c_str():"(empty)");
    if(a[0]=="check") sloppy_log("client asset availability cannot be established from server files");
}
static std::vector<std::string> read_event(const std::string &name) {return file_lines(secure_file("events",name,".evt"));}
static bool valid_event_command(const std::string &line) {
    auto first=line.substr(0,line.find(' '));
    static const std::set<std::string> allowed={"spawn","combat","world","quest","inventory","ai","entity","wait"};
    return allowed.count(first)!=0 && line.size()<=400;
}
static void event(const Args &a) {
    if(a.empty()||a[0]=="status") {sloppy_log("event=%s running=%s step=%zu/%zu tracked_entities=%zu",event_name.c_str(),event_running?"yes":"no",event_pc,event_commands.size(),event_entities.size());return;}
    if(a[0]=="list") {
        auto dir=fs::path(sloppy_cfg.save_directory)/"events";if(!fs::is_directory(dir)) return;
        for(const auto &e:fs::directory_iterator(dir)) if(e.is_regular_file()&&e.path().extension()==".evt") sloppy_log("%s",e.path().stem().string().c_str());return;
    }
    if(a[0]=="stop") {event_running=false;event_waiting=false;record("event","stopped");return;}
    require_args(a,2,"event <create|add|show|validate|run|stop> <name> ...");
    std::string name=a[1];auto path=secure_file("events",name,".evt");
    if(a[0]=="create") {if(fs::exists(path)) throw std::runtime_error("event already exists");file_write(path,"");return;}
    if(a[0]=="add") {
        require_args(a,3,"event add <name> <command> [arguments]");
        auto lines=read_event(name);if(lines.size()>=100) throw std::runtime_error("event too large");
        std::string cmd;
        for(size_t i=2;i<a.size();++i) {if(i>2) cmd+=' ';cmd+=a[i];}
        if(!valid_event_command(cmd)) throw std::runtime_error("unsupported event command");
        std::ifstream in(path,std::ios::binary);std::string text((std::istreambuf_iterator<char>(in)),{});
        file_write(path,text+cmd+"\n");return;
    }
    auto lines=read_event(name);
    if(a[0]=="show") {for(size_t i=0;i<lines.size();++i) sloppy_log("%zu: %s",i+1,lines[i].c_str());return;}
    if(a[0]=="validate") {
        int errors=0;for(size_t i=0;i<lines.size();++i) if(!lines[i].empty()&&!valid_event_command(lines[i])) {sloppy_log("invalid event step %zu",i+1);++errors;}
        if(errors) command_error("event validation failed");
        sloppy_log("event=%s steps=%zu errors=%d",name.c_str(),lines.size(),errors);return;
    }
    if(a[0]=="run") {
        loaded();if(event_running) throw std::runtime_error("stop the running event first");
        if(lines.empty()) throw std::runtime_error("empty event");
        for(const auto &line:lines) if(!line.empty()&&!valid_event_command(line)) throw std::runtime_error("event has invalid commands");
        event_name=name;event_commands=std::move(lines);event_pc=0;event_waiting=false;event_entities.clear();event_running=true;
        record("event","started "+name);return;
    }
    throw std::runtime_error("unknown event command");
}
void tick() {
    static Clock::time_point next_ai=Clock::now();
    if(Clock::now()>next_ai) {
        next_ai=Clock::now()+std::chrono::milliseconds(250);
        for(auto it=ai_modes.begin();it!=ai_modes.end();) {
            auto entity=mainplayer.scene_entities.find(it->first);
            if(entity==mainplayer.scene_entities.end() || !entity->second.alive) {ai_alerted.erase(it->first);ai_detection.erase(it->first);it=ai_modes.erase(it);continue;}
            auto mode=it->second;
            if(connected()&&(mode=="guard"||mode=="aggressive")) {
                float radius=ai_detection.count(it->first)?ai_detection.at(it->first):20.0f;
                bool alerted=devtools_distance(entity->second.pos,mainplayer.current_location.pos)<=radius;
                if(!ai_alerted.count(it->first)||ai_alerted[it->first]!=alerted) {
                    ai_alerted[it->first]=alerted;
                    MonsterForceAlertNotify n;n.set_monsterentityid(it->first);n.set_isalert(alerted);mainconn.send_packet(&n);
                    record("ai","entity="+std::to_string(it->first)+(alerted?" alert":" idle"));
                }
            }
            ++it;
        }
    }
    if(!event_running) return;
    if(!connected()) {event_running=false;record("event","stopped: disconnected");return;}
    if(event_waiting) {
        if(event_wait_kind=="seconds" && Clock::now()<event_delay_until) return;
        if(event_wait_kind=="enemies_dead") {
            bool enemies=false;
            for(int id:event_entities) if(mainplayer.scene_entities.count(id)) {enemies=true;break;}
            if(enemies) return;
        }
        event_waiting=false;
    }
    while(event_pc<event_commands.size() && event_commands[event_pc].empty()) ++event_pc;
    if(event_pc>=event_commands.size()) {event_running=false;record("event","completed "+event_name);return;}
    std::string cmd=event_commands[event_pc++];
    if(cmd.compare(0,5,"wait ")==0) {
        std::istringstream is(cmd);std::string ignored,kind;is>>ignored>>kind;
        if(kind=="seconds") {int seconds=0;if(!(is>>seconds)||seconds<0||seconds>3600) {event_running=false;record("event","invalid wait");return;}event_delay_until=Clock::now()+std::chrono::seconds(seconds);event_waiting=true;event_wait_kind=kind;}
        else if(kind=="enemies_dead") {event_waiting=true;event_wait_kind=kind;}
        else {event_running=false;record("event","unknown wait");}
        return;
    }
    std::set<int> before;
    for(const auto &e:mainplayer.scene_entities) before.insert(e.first);
    record("event","step "+std::to_string(event_pc)+" "+cmd);
    CommandLog result;auto *previous=active_command_log;active_command_log=&result;
    try {execute_repl_line(cmd);}catch(const std::exception &e){result.error=e.what();}
    active_command_log=previous;
    for(const auto &line:result.lines) sloppy_log("[EVENT] %s",line.c_str());
    if(!result.error.empty()) {
        event_running=false;
        sloppy_log("[EVENT] step %zu failed: %s",event_pc,result.error.c_str());
        record("event","failed step "+std::to_string(event_pc)+": "+result.error);return;
    }
    if(cmd.compare(0,14,"spawn monster ")==0) for(const auto &e:mainplayer.scene_entities) if(!before.count(e.first)) event_entities.insert(e.first);
}
static void dispatch(std::string label,Args raw) {
    auto a=console_ext::tokens(raw);
    try {
        if(label=="entity") entity(a);
        else if(label=="variant") variants(a);
        else if(label=="debug") debug(a);
        else if(label=="ai") ai(a);
        else if(label=="battle") battle(a);
        else if(label=="dialogue") dialogue(a);
        else if(label=="cutscene") cutscene(a);
        else if(label=="event") event(a);
    } catch(const std::exception &ex) {command_error(ex.what());sloppy_log("%s: %s",label.c_str(),ex.what());record("error",label+": "+ex.what());}
}
}
void register_devtools() {
    for(auto root:{"entity","variant","debug","ai","battle","dialogue","cutscene","event"}) rlcmd_add_no_target(root,devtools::dispatch);
}
