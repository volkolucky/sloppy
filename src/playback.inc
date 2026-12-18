 
namespace playback {
using Clock=std::chrono::steady_clock;
static std::vector<std::pair<std::string,double>> steps;
static std::vector<std::string> step_aliases;
static std::unordered_map<std::string,int> actors;
static std::string name, failure, snapshot;
static size_t cursor=0;
static bool running=false, paused=false;
static bool started_online=false;
static bool studio_enabled=false;
static std::string pending_dialogue;
static size_t pending_dialogue_step=0;
static Clock::time_point pending_dialogue_since;
static Clock::time_point until=Clock::now(), paused_at;
static std::optional<Clock::time_point> loading_since;
static double scalar(const rapidjson::Value &v,const char *key,double fallback=0) {
    if(!v.HasMember(key)) return fallback;
    if(!v[key].IsNumber() || !std::isfinite(v[key].GetDouble())) throw std::runtime_error(std::string("invalid numeric field: ")+key);
    return v[key].GetDouble();
}
static std::string text(const rapidjson::Value &v,const char *key) {
    if(!v.HasMember(key)||!v[key].IsString()) throw std::runtime_error(std::string("missing string: ")+key);
    return std::string(v[key].GetString(),v[key].GetStringLength());
}
static int id(const rapidjson::Value &v,const char *key) {
    if(!v.HasMember(key)||!v[key].IsInt()||v[key].GetInt()<=0) throw std::runtime_error(std::string("positive integer required: ")+key);
    return v[key].GetInt();
}
 
 
static std::string actor_id(const rapidjson::Value &v,const char *key) {
    if(v.HasMember(key)&&v[key].IsString()) {
        const auto raw=text(v,key);
        if(raw.size()<2||raw[0]!='$'||!devtools::valid_name(raw.substr(1)))
            throw std::runtime_error(std::string("invalid actor reference: ")+raw);
        return raw;
    }
    return std::to_string(id(v,key));
}
static std::string resolve_actors(const std::string &command) {
    std::string resolved;
    for(size_t i=0;i<command.size();) {
        if(command[i]!='$'){resolved.push_back(command[i++]);continue;}
        size_t end=i+1;
        while(end<command.size()&&(std::isalnum(static_cast<unsigned char>(command[end]))||
                                        command[end]=='_'||command[end]=='-'))++end;
        if(end==i+1)throw std::runtime_error("empty actor reference");
        const auto key=command.substr(i+1,end-i-1);
        const auto it=actors.find(key);
        if(it==actors.end())throw std::runtime_error("actor not bound: "+key);
        resolved+=std::to_string(it->second);i=end;
    }
    return resolved;
}
static void status() {
    sloppy_log("play external_dialogue=%s studio=%d", pending_dialogue.c_str(),studio_enabled);
    sloppy_log("play project=%s running=%d paused=%d step=%zu/%zu status=%s snapshot=%s error=%s",name.c_str(),running,paused,cursor,steps.size(),failure.empty()?"SERVER_ONLY":"ERROR",snapshot.c_str(),failure.c_str());
}
static void verify_dialogue(const std::string &dialogue) {
    if(!devtools::valid_name(dialogue))throw std::runtime_error("invalid dialogue_id");
    auto dr=quality_utils::read_text(std::filesystem::path("director/dialogues")/(dialogue+".json"),256*1024);
    rapidjson::Document dd;dd.Parse(dr.data(),dr.size());
    if(dd.HasParseError()||!dd.IsObject()||!dd.HasMember("id")||!dd["id"].IsString()||
       dialogue!=dd["id"].GetString()||!dd.HasMember("lines")||!dd["lines"].IsArray()||
       dd["lines"].Empty()||dd["lines"].Size()>300)
        throw std::runtime_error("invalid dialogue file: "+dialogue);
}
static void dialogue_file(const std::string &dialogue) {
    if(running)throw std::runtime_error("stop the current project first");
    if(!studio_enabled)throw std::runtime_error("play dialogue-file requires Sloppy Studio");
    verify_dialogue(dialogue);
    auto stamp=std::chrono::duration_cast<std::chrono::milliseconds>(std::chrono::system_clock::now().time_since_epoch()).count();
    snapshot="play_dialogue_"+dialogue.substr(0,32)+"_"+std::to_string(stamp);
    console_ext::create_snapshot(snapshot);
    name="dialogue_"+dialogue;steps={{"@studio_dialogue:"+dialogue,0}};
    step_aliases={""};actors.clear();cursor=0;failure.clear();
    running=true;paused=false;started_online=mainconn.peer!=nullptr;loading_since.reset();until=Clock::now();status();
}
static void project(const std::string &value,size_t start) {
    if(!devtools::valid_name(value)) throw std::runtime_error("invalid project name");
    auto raw=quality_utils::read_text(std::filesystem::path("director/projects")/(value+".json"),1024*1024);
    rapidjson::Document d; d.Parse(raw.data(),raw.size());
    if(d.HasParseError()||!d.IsObject()||!d.HasMember("steps")||!d["steps"].IsArray()||d["steps"].Size()>300)
        throw std::runtime_error("invalid project (maximum 300 steps)");
    std::vector<std::pair<std::string,double>> compiled;
    std::vector<std::string> aliases;
    std::unordered_set<std::string> used_aliases;
    for(const auto &step:d["steps"].GetArray()) {
        if(!step.IsObject()) throw std::runtime_error("project step must be an object");
        const auto kind=text(step,"type"); std::string command, bind_alias; double wait=0;
        if(kind=="command") command=text(step,"command");
        else if(kind=="scene") command="world scene "+std::to_string(id(step,"id"));
        else if(kind=="event") {
            auto event=text(step,"name"); if(!devtools::valid_name(event)) throw std::runtime_error("invalid event name");
            command="event run "+event;
        } else if(kind=="spawn_actor") {
            auto actor=text(step,"kind"); if(actor!="npc"&&actor!="monster"&&actor!="gadget") throw std::runtime_error("unsupported actor kind");
            const int count=step.HasMember("count")?id(step,"count"):1;
            if(step.HasMember("alias")) {
                bind_alias=text(step,"alias");
                if(!devtools::valid_name(bind_alias)||count!=1||!used_aliases.insert(bind_alias).second)
                    throw std::runtime_error("actor alias must be unique and count must equal 1");
            }
            command="spawn "+actor+" "+std::to_string(id(step,"id"))+" "+std::to_string(count);
        } else if(kind=="camera") {
            if(!step.HasMember("x")||!step.HasMember("y")||!step.HasMember("z")) throw std::runtime_error("camera requires x, y, z");
            command="photo look "+std::to_string(scalar(step,"x"))+" "+std::to_string(scalar(step,"y"))+" "+std::to_string(scalar(step,"z"))+" "+std::to_string(scalar(step,"duration",3));
        } else if(kind=="text_dialogue") {
            auto dialogue=text(step,"dialogue_id");
            if(!devtools::valid_name(dialogue)) throw std::runtime_error("invalid dialogue_id");
            verify_dialogue(dialogue);
            command="@studio_dialogue:"+dialogue;
        } else if(kind=="dialogue") {
            if(step.HasMember("text")||step.HasMember("speaker"))throw std::runtime_error("UNAVAILABLE: arbitrary dialogue text requires client overlay; provide talk_id and npc_entity_id");
            command="dialogue offer "+actor_id(step,"npc_entity_id")+" "+std::to_string(id(step,"talk_id"));
        } else if(kind=="cutscene") {
            command="cutscene play "+std::to_string(id(step,"id"));
        } else if(kind=="animation"||kind=="pose") {
            if(!step.HasMember("state_hash")||!step["state_hash"].IsUint())throw std::runtime_error("state_hash must be uint32");
            command="actor state "+actor_id(step,"entity_id")+" "+std::to_string(step["state_hash"].GetUint());
            if(step.HasMember("normalized_time_compact")) {
                if(!step["normalized_time_compact"].IsUint()||step["normalized_time_compact"].GetUint()>65535)throw std::runtime_error("normalized time must be 0..65535");
                command+=" "+std::to_string(step["normalized_time_compact"].GetUint());
            }
        } else if(kind=="face") {
            command="actor face-to "+actor_id(step,"entity_id")+" "+actor_id(step,"target_entity_id");
        } else if(kind=="look") {
            command="actor look "+actor_id(step,"entity_id")+" "+std::to_string(scalar(step,"x"))+" "+std::to_string(scalar(step,"y"))+" "+std::to_string(scalar(step,"z"));
        } else if(kind=="wait") {
            wait=scalar(step,"seconds",1); if(wait<0||wait>3600) throw std::runtime_error("wait must be 0..3600 seconds");
        } else throw std::runtime_error("UNAVAILABLE: project step "+kind+" requires client support");
        if(kind!="wait" && kind!="text_dialogue") {
            if(command.empty()||command.size()>400||command.find_first_of("\r\n")!=std::string::npos||command.find('\0')!=std::string::npos)
                throw std::runtime_error("invalid project command");
            auto root=command.substr(0,command.find(' '));
            if(!rlcmd_map.count(root)||root=="play"||root=="stop"||root=="script"||root=="alias"||root=="profile")
                throw std::runtime_error("unsupported project command: "+root);
        }
        compiled.emplace_back(command,wait);
        aliases.push_back(bind_alias);
    }
    if(compiled.empty()||start>=compiled.size()) throw std::runtime_error("project stage outside step range");
    for(size_t index=start;index<compiled.size();++index) {
        if(compiled[index].first.find('$')!=std::string::npos) {
            for(size_t prior=0;prior<index;++prior) {
                if(!aliases[prior].empty() && compiled[index].first.find("$"+aliases[prior])!=std::string::npos && prior<start)
                    throw std::runtime_error("start earlier: actor $"+aliases[prior]+" is created before selected stage");
            }
        }
    }
    if(running) throw std::runtime_error("stop the current project first");
    auto stamp=std::chrono::duration_cast<std::chrono::milliseconds>(std::chrono::system_clock::now().time_since_epoch()).count();
    snapshot="play_"+value.substr(0,32)+"_"+std::to_string(stamp);
    console_ext::create_snapshot(snapshot);
    name=value;steps=std::move(compiled);step_aliases=std::move(aliases);actors.clear();cursor=start;failure.clear();running=true;paused=false;pending_dialogue.clear();started_online=mainconn.peer!=nullptr;loading_since.reset();until=Clock::now();status();
}
static void dispatch(std::string,std::vector<std::string> raw) {
    try {
        auto a=console_ext::tokens(raw);
        if(a.empty()||a[0]=="status") {status();return;}
        if(a[0]=="stop"||a[0]=="reset") {running=false;paused=false;pending_dialogue.clear();if(a[0]=="reset"){cursor=0;failure.clear();}status();return;}
        if(a[0]=="pause") {if(!running||paused) throw std::runtime_error("no running project to pause");paused=true;paused_at=Clock::now();status();return;}
        if(a[0]=="resume") {if(!running||!paused) throw std::runtime_error("no paused project");until+=Clock::now()-paused_at;paused=false;status();return;}
        if(a[0]=="ui-enable") {
            console_ext::need(a,2,"play ui-enable on|off");
            if(a[1]!="on"&&a[1]!="off") throw std::runtime_error("expected on or off");
            studio_enabled=a[1]=="on";
            if(!studio_enabled&& !pending_dialogue.empty()){failure="Studio disconnected during external dialogue";running=false;pending_dialogue.clear();}
            status();return;
        }
        if(a[0]=="ui-ack") {
            console_ext::need(a,3,"play ui-ack <project> <zero_based_step>");
            if(!running||pending_dialogue.empty()||a[1]!=name ||
               a[2]!=std::to_string(pending_dialogue_step))throw std::runtime_error("dialogue acknowledgement does not match pending step");
            pending_dialogue.clear();until=Clock::now();status();return;
        }
        if(a[0]=="skip") {if(!running) throw std::runtime_error("no running project");
            if(!pending_dialogue.empty()){pending_dialogue.clear();until=Clock::now();status();return;}if(Clock::now()>=until&&cursor<steps.size())++cursor;until=Clock::now();status();return;}
        console_ext::need(a,2,"play project <name> [stage] | dialogue-file <name> | quest|dungeon|scene|event <id> | dialogue <talk_id> <npc_entity_id>");
        if(a[0]=="project") {project(a[1],a.size()>2?console_ext::integer(a[2],0,299):0);return;}
        if(a[0]=="dialogue-file") {dialogue_file(a[1]);return;}
        if(a[0]=="scene") execute_repl_line("world scene "+a[1]);
        else if(a[0]=="quest") {execute_repl_line("quest set "+a[1]+" 1");sloppy_log("PARTIAL: quest state started; original Lua quest runtime is unavailable");}
        else if(a[0]=="dungeon") {
            if(a.size()>2&&a[2]!="explore") throw std::runtime_error("UNAVAILABLE: Story mode requires quest/challenge Lua runtime");
            execute_repl_line("dungeon enter "+a[1]);
        } else if(a[0]=="event") execute_repl_line("event run "+a[1]);
        else if(a[0]=="dialogue") {
            console_ext::need(a,3,"play dialogue <talk_id> <npc_entity_id>; dialogue without NPC is UNAVAILABLE");
            execute_repl_line("dialogue offer "+a[2]+" "+a[1]);
        } else if(a[0]=="cutscene") execute_repl_line("cutscene play "+a[1]);
        else throw std::runtime_error("unknown play action");
    } catch(const std::exception &e) {command_error(e.what());sloppy_log("play: %s",e.what());}
}
void tick() {
    if(!running||paused||Clock::now()<until) return;
    if(!pending_dialogue.empty()) {
        if(Clock::now()-pending_dialogue_since>std::chrono::minutes(15)){
            failure="dialogue completion timeout: "+pending_dialogue;running=false;pending_dialogue.clear();status();
        }
        return;
    }
    if(started_online&&!mainconn.peer) {running=false;failure="client disconnected";status();return;}
     
    if(mainconn.peer&&mainplayer.current_scene_load_state!=SceneLoadState::DONE) {
        if(!loading_since) loading_since=Clock::now();
        if(Clock::now()-*loading_since>std::chrono::seconds(60)) {running=false;failure="scene load timeout";status();}
        return;
    }
    loading_since.reset();
    if(cursor>=steps.size()) {running=false;status();return;}
    const auto step=steps[cursor++];
    if(step.first.rfind("@studio_dialogue:",0)==0) {
        if(!studio_enabled){failure="step "+std::to_string(cursor)+": external dialogue requires running Sloppy Studio";running=false;status();return;}
        pending_dialogue=step.first.substr(sizeof("@studio_dialogue:")-1);
        pending_dialogue_step=cursor-1;pending_dialogue_since=Clock::now();
        rapidjson::StringBuffer buffer;rapidjson::Writer<rapidjson::StringBuffer> writer(buffer);
        writer.StartObject();writer.Key("type");writer.String("dialogue");
        writer.Key("dialogue_id");writer.String(pending_dialogue.c_str());
        writer.Key("project");writer.String(name.c_str());
        writer.Key("step");writer.Uint64(pending_dialogue_step);writer.EndObject();
        sloppy_rx.print("@sloppy_ui:%s\n",buffer.GetString());fflush(stdout);return;
    }
    if(step.first.empty()) {until=Clock::now()+std::chrono::milliseconds(static_cast<int64_t>(step.second*1000));return;}
    CommandLog result; auto *previous=active_command_log;active_command_log=&result;
    try {execute_repl_line(resolve_actors(step.first));}catch(const std::exception &e){result.error=e.what();}
    active_command_log=previous;
    for(const auto &line:result.lines) sloppy_log("[PLAY %zu] %s",cursor,line.c_str());
    if(!result.error.empty()) {failure="step "+std::to_string(cursor)+": "+result.error;running=false;status();return;}
    const auto &alias=step_aliases[cursor-1];
    if(!alias.empty()) {
         
        for(const auto &line:result.lines) {
            auto at=line.find("spawned entity=");
            if(at==std::string::npos)continue;
            at+=sizeof("spawned entity=")-1;
            auto end=at;while(end<line.size()&&std::isdigit(static_cast<unsigned char>(line[end])))++end;
            if(end==at)continue;
            try{actors[alias]=std::stoi(line.substr(at,end-at));}catch(const std::exception &){}
            if(actors.count(alias))break;
        }
        if(!actors.count(alias)) {failure="step "+std::to_string(cursor)+": spawn did not return entity ID for $"+alias;running=false;status();return;}
    }
    if(cursor>=steps.size()){running=false;status();}
}
}  
