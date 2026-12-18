 
namespace native_story {
using Clock=std::chrono::steady_clock;
static rapidjson::Document catalog;
static bool loaded=false,running=false,paused=false;
static std::vector<int> queue;
static size_t cursor=0;
static std::string mode,error,snapshot,last_saved;
static int waiting_talk=0,waiting_cutscene=0,waiting_entity=0;
static int moment=0;
static Clock::time_point waiting_since;
static std::set<int> history,started_talks;
static std::unordered_map<int,std::set<int>> offers;
static std::unordered_map<int,std::set<int>> completed_offers;
static std::unordered_map<int,int> owned;
static std::unordered_map<std::string,int> unique_entities;
static std::map<std::pair<int,int>,int> progress;
static int number(const rapidjson::Value &v,const char *key,int fallback=0) {
    return v.HasMember(key)&&v[key].IsInt()?v[key].GetInt():fallback;
}
static const rapidjson::Value *entry(const char *table,int id) {
    if(!loaded)return nullptr;
    const auto key=std::to_string(id);const auto &values=catalog[table];
    return values.HasMember(key.c_str())?&values[key.c_str()]:nullptr;
}
static void load() {
    if(loaded)return;
    auto raw=quality_utils::read_text("story/catalog.json",8*1024*1024);
    catalog.Parse(raw.data(),raw.size());
    if(catalog.HasParseError()||!catalog.IsObject()||number(catalog,"version")!=1||
       !catalog.HasMember("quests")||!catalog["quests"].IsObject()||!catalog.HasMember("talks")||!catalog["talks"].IsObject())
        throw std::runtime_error("invalid native story catalog");
    loaded=true;
}
static int state(int quest) {
    auto it=mainplayer.quest_states.find(quest);return it==mainplayer.quest_states.end()?0:it->second;
}
static int parent() {return mode=="quests"&&cursor<queue.size()?queue[cursor]:0;}
static bool active_quest(int quest) {
    const auto *q=entry("quests",quest);
    return running&&mode=="quests"&&((q&&number(*q,"parent")==parent()&&state(quest)==2)||quest==parent());
}
static void save() {
    rapidjson::StringBuffer buffer;rapidjson::Writer<rapidjson::StringBuffer> w(buffer);
    w.StartObject();w.Key("version");w.Int(1);w.Key("running");w.Bool(running);w.Key("paused");w.Bool(paused);
    w.Key("mode");w.String(mode.c_str());w.Key("cursor");w.Uint64(cursor);
    w.Key("snapshot");w.String(snapshot.c_str());w.Key("error");w.String(error.c_str());
    w.Key("moment");w.Int(moment);
    w.Key("queue");w.StartArray();for(int id:queue)w.Int(id);w.EndArray();
    w.Key("history");w.StartArray();for(int id:history)w.Int(id);w.EndArray();
    w.Key("progress");w.StartArray();for(const auto &value:progress){w.StartArray();w.Int(value.first.first);w.Int(value.first.second);w.Int(value.second);w.EndArray();}w.EndArray();
    w.EndObject();mainplayer.native_story_state.assign(buffer.GetString(),buffer.GetSize());
    last_saved=mainplayer.native_story_state;
    if(!player_save::save())throw std::runtime_error("native story save failed");
}
static void restore_state() {
    if(mainplayer.native_story_state==last_saved)return;
    completed_offers.clear();
    if(mainplayer.native_story_state.empty()) {
        queue.clear();history.clear();progress.clear();offers.clear();owned.clear();unique_entities.clear();started_talks.clear();
        running=paused=false;mode.clear();error.clear();snapshot.clear();waiting_talk=waiting_cutscene=waiting_entity=moment=0;cursor=0;last_saved.clear();return;
    }
    load();rapidjson::Document d;d.Parse(mainplayer.native_story_state.c_str());
    if(d.HasParseError()||!d.IsObject()||number(d,"version")!=1)throw std::runtime_error("invalid saved native story session");
    for(const char *key:{"mode","snapshot","error"})if(!d.HasMember(key)||!d[key].IsString())throw std::runtime_error("invalid saved story string");
    for(const char *key:{"running","paused"})if(!d.HasMember(key)||!d[key].IsBool())throw std::runtime_error("invalid saved story flag");
    for(const char *key:{"queue","history","progress"})if(!d.HasMember(key)||!d[key].IsArray()||d[key].Size()>10000)throw std::runtime_error("invalid saved story collection");
    if(!d.HasMember("cursor")||!d["cursor"].IsUint64()||d["cursor"].GetUint64()>d["queue"].Size())throw std::runtime_error("invalid saved story cursor");
    for(const auto &v:d["queue"].GetArray())if(!v.IsInt()||v.GetInt()<=0)throw std::runtime_error("invalid saved story ID");
    for(const auto &v:d["history"].GetArray())if(!v.IsInt()||v.GetInt()<=0)throw std::runtime_error("invalid saved Talk ID");
    for(const auto &v:d["progress"].GetArray())if(!v.IsArray()||v.Size()!=3||!v[0].IsInt()||!v[1].IsInt()||!v[2].IsInt()||v[2].GetInt()<0)throw std::runtime_error("invalid saved story progress");
    queue.clear();history.clear();progress.clear();offers.clear();owned.clear();unique_entities.clear();started_talks.clear();
    for(const auto &v:d["queue"].GetArray())queue.push_back(v.GetInt());
    for(const auto &v:d["history"].GetArray())history.insert(v.GetInt());
    for(const auto &v:d["progress"].GetArray())progress[{v[0].GetInt(),v[1].GetInt()}]=v[2].GetInt();
    mode=d["mode"].GetString();cursor=d["cursor"].GetUint64();running=d["running"].GetBool();paused=d["paused"].GetBool();
    moment=number(d,"moment");if(moment&&!entry("quests",moment))throw std::runtime_error("unknown saved story moment");
    if(mode!="quests"&&mode!="talks"&&mode!="cutscenes"&&!(mode.empty()&&queue.empty()&&!running))throw std::runtime_error("invalid saved native story mode");
    for(int id:queue)if(!entry(mode=="quests"?"parents":mode=="talks"?"talks":"cutscenes",id))throw std::runtime_error("unknown saved native story ID");
    snapshot=d["snapshot"].GetString();error=d["error"].GetString();waiting_talk=waiting_cutscene=waiting_entity=0;
    if(cursor>queue.size())throw std::runtime_error("invalid saved story cursor");
    last_saved=mainplayer.native_story_state;
}
void fill_quest(Quest *q,int id,int value) {
    load();
    q->set_questid(id);q->set_state(value);
    const auto *row=entry("quests",id);
    if(row) {q->set_parentquestid(number(*row,"parent"));q->set_questconfigid(id);}
    if(value==2) {q->set_starttime(static_cast<uint32_t>(std::time(nullptr)));q->set_startgametime(mainplayer.game_time);}
}
static void publish(int id,int value) {
    mainplayer.quest_states[id]=value;
    if(mainconn.peer) {QuestListUpdateNotify n;fill_quest(n.add_questlist(),id,value);mainconn.send_packet(&n);}
    sloppy_log("[STORY] quest=%d state=%d parent=%d",id,value,parent());
}
static bool combine(const std::vector<bool> &values,int logic,bool empty) {
    if(values.empty())return empty;
    if(logic==0||logic==1)return std::all_of(values.begin(),values.end(),[](bool v){return v;});
    if(logic==2)return std::any_of(values.begin(),values.end(),[](bool v){return v;});
    if(logic==3)return !std::any_of(values.begin(),values.end(),[](bool v){return v;});
    return false;
}
static bool conditions(const rapidjson::Value &conditions,int logic) {
    std::vector<bool> values;
    for(const auto &condition:conditions.GetArray()) {
        int type=number(condition,"type"),id=number(condition,"param"),wanted=number(condition,"param2");
        if(type==1)values.push_back(state(id)==wanted);
        else if(type==2)values.push_back(state(id)!=wanted);
        else return false;  
    }
    return combine(values,logic,true);
}
static bool completed(const rapidjson::Value &quest,const char *field,const char *logic_field,bool empty=false) {
    std::vector<bool> values;int index=std::string(field)=="fail"?100:0;
    for(const auto &condition:quest[field].GetArray()) {
        int type=number(condition,"type"),count=std::max(1,number(condition,"count",1));
        bool met=progress[{number(quest,"id"),index++}]>=count;
        if(type==18) {
            const std::string range=condition["complex"].GetString();
            int from=0,to=0;char comma=0;std::istringstream input(range);
            if(input>>from>>comma>>to&&comma==','&&from>=0&&from<=24&&to>=0&&to<=24) {
                float hour=static_cast<float>(mainplayer.game_time)/3600;
                met=from<=to?(hour>=from&&hour<=to):(hour>=from||hour<=to);
            }
        }
        values.push_back(met);
    }
    return combine(values,number(quest,logic_field,1),empty);
}
static bool execute_actions(const rapidjson::Value &actions) {
     
    for(const auto &a:actions.GetArray())if(number(a,"type")!=0&&number(a,"type")!=21) {
        error="quest execution type "+std::to_string(number(a,"type"))+" is not implemented; progression paused (no fake completion)";
        paused=true;return false;
    }
    for(const auto &a:actions.GetArray())if(number(a,"type")==21) {
        int hour=number(a,"param");if(hour<0||hour>24)throw std::runtime_error("invalid story game time");
        mainplayer.game_time=(hour%24)*3600;console_ext::sync_time();
    }
    return true;
}
static void add_event(int type,int param,int count,bool persist) {
    if(!running||mode!="quests"||count<1||count>1000)return;
    for(auto it=catalog["quests"].MemberBegin();it!=catalog["quests"].MemberEnd();++it) {
        const auto &q=it->value;int qid=number(q,"id");if(number(q,"parent")!=parent()||state(qid)!=2)continue;
        for(const char *field:{"finish","fail"}) {
        int index=std::string(field)=="fail"?100:0;
        for(const auto &condition:q[field].GetArray()) {
            int expected=number(condition,"param"),wanted=std::max(1,number(condition,"count",1));
            if(number(condition,"type")==type&&(expected==0||expected==param)&&std::string(condition["complex"].GetString()).empty()) {
                auto &n=progress[{qid,index}];n=std::min(wanted,n+count);
            }
            ++index;
        }
        }
    }
    if(persist)save();
}
void event(int type,int param,int count) {add_event(type,param,count,true);}
static bool offered(int talk) {
    for(const auto &p:offers)if(p.second.count(talk))return true;
    return false;
}
static void finish_talk(int talk) {
    if(!started_talks.erase(talk))return;
    history.insert(talk);for(auto &p:offers)if(p.second.erase(talk))completed_offers[p.first].insert(talk);
    add_event(2,talk,1,false);add_event(22,talk,1,false);
    if(waiting_talk==talk) {waiting_talk=waiting_entity=0;if(mode=="talks")++cursor;}
    save();sloppy_log("[STORY] native talk finished=%d",talk);
}
static void offer(int entity,int talk) {
    const auto *t=entry("talks",talk);if(!t)throw std::runtime_error("native Talk ID missing");
    auto found=mainplayer.scene_entities.find(entity);
    if(found==mainplayer.scene_entities.end()||!found->second.alive||found->second.entity_type!=ProtEntityType::PROT_ENTITY_NPC)
        throw std::runtime_error("native talk requires a live NPC");
    int npc=found->second.npc()->npc_id;bool matches=false;
    for(const auto &actor:(*t)["actors"].GetArray())if(actor.GetInt()==npc)matches=true;
    if(!matches)throw std::runtime_error("Talk ID does not belong to this NPC");
    offers[entity].insert(talk);completed_offers[entity].erase(talk);NpcTalkStateNotify n;auto *info=n.add_talkinfolist();info->set_entityid(entity);
    for(int id:offers[entity])info->add_talkidlist(id);mainconn.send_packet(&n);
}
static void offer_for_actor(int eid) {
    const auto found=mainplayer.scene_entities.find(eid);
    if(found==mainplayer.scene_entities.end()||!found->second.alive||found->second.entity_type!=ProtEntityType::PROT_ENTITY_NPC)return;
    int npc=found->second.npc()->npc_id;
    for(auto it=catalog["talks"].MemberBegin();it!=catalog["talks"].MemberEnd();++it) {
        const auto &talk=it->value;bool relevant=false;
        for(const auto &c:talk["conditions"].GetArray()) {
            const auto *q=entry("quests",number(c,"param"));if(q&&number(*q,"parent")==parent())relevant=true;
        }
        if(!relevant||!conditions(talk["conditions"],number(talk,"logic",1)))continue;
        for(const auto &id:talk["actors"].GetArray())if(id.GetInt()==npc&&!offers[eid].count(number(talk,"id")))offer(eid,number(talk,"id"));
    }
}
bool handle_talk(YSConnection *conn,const NpcTalkReq *req) {
     
     
    auto finished=completed_offers.find(req->npcentityid());
    if(req->talktype()==NpcTalkType::TALK_FINISH&&finished!=completed_offers.end()&&finished->second.count(req->talkid())) {
        NpcTalkRsp rsp;rsp.set_npcentityid(req->npcentityid());rsp.set_talktype(req->talktype());rsp.set_curtalkid(req->talkid());rsp.set_retcode(0);conn->send_packet(&rsp);return true;
    }
    auto it=offers.find(req->npcentityid());if(it==offers.end())return false;
    int talk=it->second.count(req->talkid())?static_cast<int>(req->talkid()):0;
    if(!talk)for(int candidate:it->second) {
        const auto *t=entry("talks",candidate);
        if(t&&t->HasMember("lines"))for(const auto &line:(*t)["lines"].GetArray())if(line.GetInt()==static_cast<int>(req->talkid()))talk=candidate;
    }
    if(!talk)return false;
    NpcTalkRsp rsp;rsp.set_npcentityid(req->npcentityid());rsp.set_talktype(req->talktype());rsp.set_curtalkid(req->talkid());
    bool accepted=req->talktype()>=NpcTalkType::TALK_START&&req->talktype()<=NpcTalkType::TALK_FINISH;
    if(req->talktype()!=NpcTalkType::TALK_START&&!started_talks.count(talk))accepted=false;
    if(accepted&&req->talktype()==NpcTalkType::TALK_START)started_talks.insert(talk);
    if(accepted&&req->talktype()==NpcTalkType::TALK_FINISH)finish_talk(talk);
    rsp.set_retcode(accepted?Retcode::RET_SUCC:Retcode::RET_FAIL);conn->send_packet(&rsp);
    return true;
}
void log_talk(YSConnection *,const LogTalkNotify *req) {
    if(!offered(req->talkid()))return;
    if(req->isstart())started_talks.insert(req->talkid());else finish_talk(req->talkid());
}
void cutscene_finished(YSConnection *conn,const CutSceneFinishNotify *req) {
    if(!running||!entry("cutscenes",req->cutsceneid()))return;
    if(waiting_cutscene&&static_cast<int>(req->cutsceneid())!=waiting_cutscene)return;
    if(waiting_cutscene) {waiting_cutscene=0;if(mode=="cutscenes")++cursor;save();}
    CutSceneEndNotify end;end.set_cutsceneid(req->cutsceneid());end.set_retcode(0);conn->send_packet(&end);
}
void progress_request(YSConnection *conn,const AddQuestContentProgressReq *req) {
    AddQuestContentProgressRsp rsp;rsp.set_contenttype(req->contenttype());rsp.set_retcode(Retcode::RET_FAIL);
     
    bool allowed=running&&(req->contenttype()==4||req->contenttype()==8||req->contenttype()==24)&&req->addprogress()==1;
    bool expected=false;
    if(allowed)for(auto it=catalog["quests"].MemberBegin();it!=catalog["quests"].MemberEnd();++it) {
        const auto &q=it->value;if(number(q,"parent")!=parent()||state(number(q,"id"))!=2)continue;
        for(const char *field:{"finish","fail"})for(const auto &c:q[field].GetArray())if(number(c,"type")==static_cast<int>(req->contenttype())&&
            (number(c,"param")==static_cast<int>(req->param())||number(c,"param")==0))expected=true;
    }
    if(expected) {event(req->contenttype(),req->param(),1);rsp.set_retcode(Retcode::RET_SUCC);}
    conn->send_packet(&rsp);
}
void talk_history(YSConnection *conn,const GetQuestTalkHistoryReq *req) {
    GetQuestTalkHistoryRsp rsp;rsp.set_parentquestid(req->parentquestid());rsp.set_retcode(0);
    const auto *p=entry("parents",req->parentquestid());
    if(p)for(int talk:history) {
        const auto *t=entry("talks",talk);bool relevant=false;
        if(t)for(const auto &cond:(*t)["conditions"].GetArray()) {
            const auto *q=entry("quests",number(cond,"param"));
            if(q&&number(*q,"parent")==static_cast<int>(req->parentquestid()))relevant=true;
        }
        if(relevant)rsp.add_talkidlist(talk);
    }
    conn->send_packet(&rsp);
}
void create_entity(YSConnection *conn,const QuestCreateEntityReq *req) {
    QuestCreateEntityRsp rsp;rsp.set_retcode(Retcode::RET_FAIL);rsp.set_questid(req->questid());rsp.set_isrewind(req->isrewind());
    *rsp.mutable_entity()=req->entity();
    try {
        if(!active_quest(req->questid()))throw std::runtime_error("quest is not active");
        const auto &info=req->entity();
        if(info.sceneid()&&info.sceneid()!=static_cast<unsigned>(mainplayer.current_location.sceneid))throw std::runtime_error("quest scene mismatch");
        for(float x:{info.pos().x(),info.pos().y(),info.pos().z(),info.rot().x(),info.rot().y(),info.rot().z()})
            if(!std::isfinite(x)||std::abs(x)>1000000)throw std::runtime_error("invalid actor coordinates");
        if(owned.size()>=128||mainplayer.scene_entities.size()>=2000)throw std::runtime_error("quest actor capacity exceeded");
        const std::string key=std::to_string(req->questid())+":"+std::to_string(info.clientuniqueid());
        int eid=info.clientuniqueid()&&unique_entities.count(key)?unique_entities[key]:0;
        auto existing=mainplayer.scene_entities.find(eid);
        if(existing==mainplayer.scene_entities.end()||!existing->second.alive) {
            YSRuntimeEntity *entity=nullptr;
            if(info.npcid()&&exceloutput::npc_datas.count(info.npcid()))entity=mainplayer.scene_spawn_npc(info.npcid());
            else if(info.monsterid()&&exceloutput::monster_datas.count(info.monsterid()))entity=mainplayer.scene_spawn_monster(info.monsterid());
            else if(info.gadgetid()&&exceloutput::gadget_datas.count(info.gadgetid()))entity=mainplayer.scene_spawn_gadget(info.gadgetid());
            else throw std::runtime_error("unknown quest actor ID");
            entity->pos=Vec3f(info.pos().x(),info.pos().y(),info.pos().z());entity->rot=Vec3f(info.rot().x(),info.rot().y(),info.rot().z());
            eid=entity->runtime_entity_id;owned[eid]=req->questid();if(info.clientuniqueid())unique_entities[key]=eid;
            mainplayer.scene_flush_entities();
        }
        rsp.set_entityid(eid);rsp.set_retcode(Retcode::RET_SUCC);
        if(mode=="quests")offer_for_actor(eid);
    } catch(const std::exception &e) {sloppy_log("[STORY] actor creation rejected: %s",e.what());}
    conn->send_packet(&rsp);
}
void destroy_entity(YSConnection *conn,const QuestDestroyEntityReq *req) {
    QuestDestroyEntityRsp rsp;rsp.set_entityid(req->entityid());rsp.set_questid(req->questid());rsp.set_retcode(Retcode::RET_FAIL);
    if(owned.count(req->entityid())&&owned[req->entityid()]==static_cast<int>(req->questid())) {
        auto it=mainplayer.scene_entities.find(req->entityid());
        if(it!=mainplayer.scene_entities.end()&&it->second.alive) {mainplayer.scene_despawn_entity(req->entityid());mainplayer.scene_flush_entities();}
        owned.erase(req->entityid());offers.erase(req->entityid());rsp.set_retcode(Retcode::RET_SUCC);
    }
    conn->send_packet(&rsp);
}
static void status() {
    sloppy_log("[STORY] mode=%s running=%d paused=%d stage=%zu/%zu parent=%d talk=%d cutscene=%d snapshot=%s error=%s",
        mode.c_str(),running,paused,cursor,queue.size(),parent(),waiting_talk,waiting_cutscene,snapshot.c_str(),error.c_str());
    if(parent())for(const auto &id:(*entry("parents",parent()))["quests"].GetArray())if(state(id.GetInt())==2) {
        const auto &q=*entry("quests",id.GetInt());
        for(const auto &c:q["finish"].GetArray())sloppy_log("[STORY] waiting quest=%d event=%d param=%d",id.GetInt(),number(c,"type"),number(c,"param"));
    }
}
static void cleanup_actors() {
    bool changed=false;
    for(const auto &p:owned) {
        auto found=mainplayer.scene_entities.find(p.first);
        if(found!=mainplayer.scene_entities.end()&&found->second.alive) {mainplayer.scene_despawn_entity(p.first);changed=true;}
    }
    owned.clear();unique_entities.clear();
    if(changed&&mainconn.peer)mainplayer.scene_flush_entities();
}
static void start(const std::string &kind,const std::vector<int> &ids,bool replay,int selected_moment=0) {
    load();if(ids.empty())throw std::runtime_error("empty story sequence");
    if(running||playback::running)throw std::runtime_error("stop the active story/director project first");
    const char *table=kind=="quests"?"parents":kind=="talks"?"talks":"cutscenes";
    for(int id:ids)if(!entry(table,id))throw std::runtime_error("unknown native story ID "+std::to_string(id));
    if(kind=="quests")for(int id:ids)if((*entry("parents",id))["quests"].Empty())throw std::runtime_error("parent quest has no source stages");
    cleanup_actors();
    completed_offers.clear();
    auto stamp=std::chrono::duration_cast<std::chrono::milliseconds>(std::chrono::system_clock::now().time_since_epoch()).count();
    snapshot="native_story_"+std::to_string(stamp);console_ext::create_snapshot(snapshot);
    mode=kind;queue=ids;cursor=0;moment=selected_moment;running=true;paused=false;error.clear();offers.clear();started_talks.clear();owned.clear();unique_entities.clear();progress.clear();
    waiting_talk=waiting_cutscene=waiting_entity=0;
    if(replay&&kind=="quests")for(int id:ids)for(const auto &qid:(*entry("parents",id))["quests"].GetArray())publish(qid.GetInt(),0);
     
    if(replay&&kind=="quests")for(int id:ids)for(const auto &qid:(*entry("parents",id))["quests"].GetArray())
        for(const auto &c:(*entry("quests",qid.GetInt()))["accept"].GetArray()) {
            const auto *q=entry("quests",number(c,"param"));
            if(number(c,"type")==1&&q&&std::find(ids.begin(),ids.end(),number(*q,"parent"))==ids.end())publish(number(c,"param"),number(c,"param2"));
        }
    if(moment) {
        std::set<int> visited;
        std::function<void(int)> prepare=[&](int id) {
            if(!visited.insert(id).second)return;
            const auto *q=entry("quests",id);if(!q)return;
            for(const auto &c:(*q)["accept"].GetArray())if(number(c,"type")==1) {
                int prior=number(c,"param");if(prior==moment)throw std::runtime_error("cyclic native moment prerequisite");
                prepare(prior);publish(prior,number(c,"param2"));
            }
        };
        prepare(moment);
    }
    save();status();
}
void tick() {
    try {
        restore_state();
        if(!running||paused||!mainconn.peer||mainplayer.current_scene_load_state!=SceneLoadState::DONE)return;
        static auto next=Clock::now();if(Clock::now()<next)return;next=Clock::now()+std::chrono::milliseconds(100);
        for(auto it=owned.begin();it!=owned.end();) {
            auto entity=mainplayer.scene_entities.find(it->first);
            if(entity==mainplayer.scene_entities.end()||!entity->second.alive) {offers.erase(it->first);it=owned.erase(it);}else ++it;
        }
        if(waiting_talk||waiting_cutscene) {
            if(Clock::now()-waiting_since>std::chrono::minutes(15)) {error="native client acknowledgement timeout; no completion assumed";paused=true;save();}
            return;
        }
        if(cursor>=queue.size()) {running=false;save();status();return;}
        if(mode=="cutscenes") {
            waiting_cutscene=queue[cursor];waiting_since=Clock::now();CutSceneBeginNotify n;n.set_cutsceneid(waiting_cutscene);n.set_iswaitothers(false);mainconn.send_packet(&n);return;
        }
        if(mode=="talks") {
            const auto &talk=*entry("talks",queue[cursor]);
            if(talk["actors"].Empty())throw std::runtime_error("narrator-only Talk requires the original quest script; no fake NPC fallback");
            int eid=0,offset=0;
            for(const auto &actor:talk["actors"].GetArray()) {
                int npc=actor.GetInt(),found=0;
                if(!exceloutput::npc_datas.count(npc))throw std::runtime_error("Talk actor is missing from NPC resources");
                for(const auto &p:mainplayer.scene_entities)if(p.second.alive&&p.second.entity_type==ProtEntityType::PROT_ENTITY_NPC&&p.second.npc()->npc_id==npc){found=p.first;break;}
                if(!found) {
                    if(owned.size()>=128||mainplayer.scene_entities.size()>=2000)throw std::runtime_error("Talk actor capacity exceeded");
                    auto *e=mainplayer.scene_spawn_npc(npc);e->pos=mainplayer.current_location.pos;e->pos.x+=2+offset*2;found=e->runtime_entity_id;owned[found]=0;
                }
                if(!eid)eid=found;++offset;
            }
            mainplayer.scene_flush_entities();
            offer(eid,queue[cursor]);waiting_talk=queue[cursor];waiting_entity=eid;waiting_since=Clock::now();
            sloppy_log("[STORY] native talk=%d NPC entity=%d; use in-game interaction if it does not auto-start",waiting_talk,eid);return;
        }
        bool changed=false,done=true,ended=false;const auto &p=*entry("parents",parent());
        for(const auto &id:p["quests"].GetArray()) {
            int qid=id.GetInt();const auto &q=*entry("quests",qid);
            if(moment&&qid!=moment)continue;
            if(state(qid)==0&&conditions(q["accept"],number(q,"accept_logic",1))) {
                if(!execute_actions(q["start_exec"])) {save();return;}
                publish(qid,2);changed=true;
            }
            if(state(qid)==2&&completed(q,"fail","fail_logic")) {
                if(!execute_actions(q["fail_exec"])) {save();return;}
                publish(qid,4);changed=true;
            }
            if(state(qid)==2&&completed(q,"finish","finish_logic")) {
                if(!execute_actions(q["finish_exec"])) {save();return;}
                publish(qid,3);changed=true;
            }
            if(state(qid)!=3)done=false;
            if(state(qid)==3&&q["end_parent"].GetBool())ended=true;
        }
        for(const auto &entity:mainplayer.scene_entities)offer_for_actor(entity.first);
        if(moment&&done) {++cursor;changed=true;}
        else if(!moment&&(done||ended)&&!p["quests"].Empty()) {
            FinishedParentQuestUpdateNotify notify;auto *finished=notify.add_parentquestlist();finished->set_parentquestid(parent());finished->set_isfinished(true);
            for(const auto &id:p["quests"].GetArray()) {auto *q=finished->add_childquestlist();q->set_questid(id.GetInt());q->set_state(state(id.GetInt()));}
            mainconn.send_packet(&notify);++cursor;changed=true;
        }
        if(changed)save();
    } catch(const std::exception &e) {error=e.what();paused=true;sloppy_log("[STORY] %s",e.what());}
}
void on_login() {
    completed_offers.clear();
    load();restore_state();offers.clear();started_talks.clear();owned.clear();unique_entities.clear();
    waiting_talk=waiting_cutscene=waiting_entity=0;
}
static void dispatch(std::string,std::vector<std::string> raw) {
    try {
        load();if(!mainplayer.native_story_state.empty())restore_state();
        auto a=console_ext::tokens(raw);
        if(a.empty()||a[0]=="status") {status();return;}
        if(a[0]=="stop") {
            if(waiting_cutscene&&mainconn.peer) {CutSceneEndNotify n;n.set_cutsceneid(waiting_cutscene);n.set_retcode(0);mainconn.send_packet(&n);}
            if(mainconn.peer)for(const auto &p:offers) {NpcTalkStateNotify n;n.add_talkinfolist()->set_entityid(p.first);mainconn.send_packet(&n);}
            cleanup_actors();
            running=false;waiting_talk=waiting_cutscene=waiting_entity=0;offers.clear();started_talks.clear();save();return;
        }
        if(a[0]=="pause"||a[0]=="resume") {paused=a[0]=="pause";error.clear();save();return;}
        if(a[0]=="restore") {
            if(snapshot.empty())throw std::runtime_error("no native story snapshot");
            running=false;console_ext::restore_snapshot(snapshot);last_saved="force snapshot reload";restore_state();return;
        }
        if(a[0]=="campaign") {
            std::vector<int> ids;for(const auto &id:catalog["main_order"].GetArray())ids.push_back(id.GetInt());start("quests",ids,true);return;
        }
        console_ext::need(a,2,"story quest|replay <parent_id> | talk <talk_id...> | cutscene <id...> | preset <name> | campaign | status|pause|resume|stop|restore");
        if(a[0]=="preset") {
            if(!devtools::valid_name(a[1]))throw std::runtime_error("invalid preset name");
            auto data=quality_utils::read_text("story/presets.json");rapidjson::Document presets;presets.Parse(data.c_str());
            if(presets.HasParseError()||!presets.IsObject()||!presets.HasMember("presets"))throw std::runtime_error("invalid story presets");
            for(const auto &p:presets["presets"].GetArray())if(a[1]==p["id"].GetString()) {
                std::string kind=p.HasMember("mode")?p["mode"].GetString():"quests";
                if(kind!="quests"&&kind!="talks"&&kind!="cutscenes")throw std::runtime_error("invalid native preset mode");
                const char *key=kind=="quests"?"parents":"ids";
                if(!p.HasMember(key)||!p[key].IsArray()||p[key].Size()>1024)throw std::runtime_error("invalid preset IDs");
                std::vector<int> ids;for(const auto &id:p[key].GetArray()) {if(!id.IsInt())throw std::runtime_error("preset ID must be integer");ids.push_back(id.GetInt());}
                start(kind,ids,kind=="quests");return;
            }
            throw std::runtime_error("unknown story preset");
        }
        std::vector<int> ids;for(size_t i=1;i<a.size();++i)ids.push_back(console_ext::integer(a[i],1,INT32_MAX-1));
        if(a[0]=="moment") {
            if(ids.size()!=1||!entry("quests",ids[0]))throw std::runtime_error("story moment requires one known child quest ID");
            start("quests",{number(*entry("quests",ids[0]),"parent")},true,ids[0]);return;
        }
        if(a[0]=="quest"||a[0]=="replay")start("quests",ids,a[0]=="replay");
        else if(a[0]=="talk")start("talks",ids,false);
        else if(a[0]=="cutscene")start("cutscenes",ids,false);
        else throw std::runtime_error("unknown native story command");
    } catch(const std::exception &e) {command_error(e.what());sloppy_log("[STORY] %s",e.what());}
}
}  
