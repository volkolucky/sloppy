 

 
#include <algorithm>
#include <map>
#include <atomic>
#include <array>
#include "gameplay_rules.hpp"
#include "stamina_statue_rules.hpp"
#include "statue_rules.hpp"
#include <cassert>
#include <cstdint>
#include <csignal>
#include <cstdio>
#include <cstring>
#include <fstream>
#include <math.h>
#include <memory>
#include <sstream>
#include <string>
#include <unordered_map>
#include <unordered_set>
#include <vector>
#include <iostream>
#include <thread>
#include <condition_variable>
#include <mutex>
#include <optional>
#include <variant>
#include <filesystem>
#include <limits>
#include <chrono>
#include <iomanip>
#include <cctype>
#include <functional>
#include <deque>
#include <set>
#include <ctime>
#include "quality_utils.hpp"
#include <rapidjson/document.h>
#include <rapidjson/stringbuffer.h>
#include <rapidjson/writer.h>
#include "durable_store.hpp"
#ifdef _WIN32
#include <io.h>
#include <windows.h>
#else
#include <unistd.h>
#include <poll.h>
#endif

 
#include <enet/enet.h>

 
#include <replxx.hxx>

 
#include <google/protobuf/descriptor.h>
#include <google/protobuf/message.h>
#include <google/protobuf/util/json_util.h>

 
#include <ini.h>

 
#include "proto/AvatarSkillDepotChangeNotify.pb.h"
#include "proto/AvatarTeam.pb.h"
#include "proto/BuyGoodsReq.pb.h"
#include "proto/BuyGoodsRsp.pb.h"
#include "proto/ChangeAvatarReq.pb.h"
#include "proto/ChangeAvatarRsp.pb.h"
#include "proto/EquipParam.pb.h"
#include "proto/GetAllMailReq.pb.h"
#include "proto/GetAllMailRsp.pb.h"
#include "proto/GetMailItemReq.pb.h"
#include "proto/GetMailItemRsp.pb.h"
#include "proto/ReadMailNotify.pb.h"
#include "proto/DelMailReq.pb.h"
#include "proto/DelMailRsp.pb.h"
#include "proto/MailChangeNotify.pb.h"
#include "proto/ClientNewMailNotify.pb.h"
#include "proto/GetPlayerTokenRsp.pb.h"
#include "proto/GetShopReq.pb.h"
#include "proto/GetShopRsp.pb.h"
#include "proto/Material.pb.h"
#include "proto/ProtEntityType.pb.h"
#include "proto/Reliquary.pb.h"
#include "proto/Retcode.pb.h"
#include "proto/AvatarDataNotify.pb.h"
#include "proto/AvatarLifeStateChangeNotify.pb.h"
#include "proto/AvatarSkillInfoNotify.pb.h"
#include "proto/AvatarFightPropUpdateNotify.pb.h"
#include "proto/SceneAvatarStaminaStepReq.pb.h"
#include "proto/GadgetStateNotify.pb.h"
#include "proto/SceneAvatarStaminaStepRsp.pb.h"
#include "proto/EvtDoSkillSuccNotify.pb.h"
#include "proto/EvtCostStaminaNotify.pb.h"
#include "proto/UnlockTransPointReq.pb.h"
#include "proto/UnlockTransPointRsp.pb.h"
#include "proto/EnterTransPointRegionNotify.pb.h"
#include "proto/ScenePointUnlockNotify.pb.h"
#include "proto/LevelupCityReq.pb.h"
#include "proto/LevelupCityRsp.pb.h"
#include "proto/GadgetInteractReq.pb.h"
#include "proto/GadgetInteractRsp.pb.h"
#include "proto/DungeonChallengeBeginNotify.pb.h"
#include "proto/DungeonChallengeFinishNotify.pb.h"
#include "proto/MotionState.pb.h"
#include "proto/AvatarInfo.pb.h"
#include "proto/GetPlayerTokenReq.pb.h"
#include "proto/OpenStateUpdateNotify.pb.h"
#include "proto/PlayerDataNotify.pb.h"
#include "proto/PlayerLoginReq.pb.h"
#include "proto/PlayerEnterSceneNotify.pb.h"
#include "proto/PlayerLoginRsp.pb.h"
#include "proto/PingReq.pb.h"
#include "proto/PingRsp.pb.h"
#include "proto/EnterSceneReadyReq.pb.h"
#include "proto/EnterSceneReadyRsp.pb.h"
#include "proto/GetSceneAreaReq.pb.h"
#include "proto/GetSceneAreaRsp.pb.h"
#include "proto/SceneEntityDisappearNotify.pb.h"
#include "proto/SceneEntityInfo.pb.h"
#include "proto/SceneGadgetInfo.pb.h"
#include "proto/SceneGetAreaExplorePercentReq.pb.h"
#include "proto/SceneGetAreaExplorePercentRsp.pb.h"
#include "proto/SceneInitFinishReq.pb.h"
#include "proto/SceneInitFinishRsp.pb.h"
#include "proto/EnterSceneDoneReq.pb.h"
#include "proto/EnterSceneDoneRsp.pb.h"
#include "proto/PlayerSetPauseReq.pb.h"
#include "proto/PlayerSetPauseRsp.pb.h"
#include "proto/EnterScenePeerNotify.pb.h"
#include "proto/GetScenePointReq.pb.h"
#include "proto/GetScenePointRsp.pb.h"
#include "proto/SceneNpcInfo.pb.h"
#include "proto/ScenePlayerInfo.pb.h"
#include "proto/AvatarEnterSceneInfo.pb.h"
#include "proto/AvatarEquipChangeNotify.pb.h"
#include "proto/HostPlayerNotify.pb.h"
#include "proto/ScenePlayerInfoNotify.pb.h"
#include "proto/PlayerEnterSceneInfoNotify.pb.h"
#include "proto/SceneEntityAppearNotify.pb.h"
#include "proto/ScenePlayerLocationNotify.pb.h"
#include "proto/PlayerStoreNotify.pb.h"
#include "proto/StoreItemChangeNotify.pb.h"
#include "proto/StoreItemDelNotify.pb.h"
#include "proto/AvatarAddNotify.pb.h"
#include "proto/AvatarPropNotify.pb.h"
#include "proto/AvatarFightPropNotify.pb.h"
#include "proto/QuestDelNotify.pb.h"
#include "proto/EntityFightPropUpdateNotify.pb.h"
#include "proto/MonsterForceAiNotify.pb.h"
#include "proto/NpcTalkStateNotify.pb.h"
#include "proto/NpcTalkReq.pb.h"
#include "proto/NpcTalkRsp.pb.h"
#include "proto/QuestCreateEntityReq.pb.h"
#include "proto/QuestCreateEntityRsp.pb.h"
#include "proto/QuestDestroyEntityReq.pb.h"
#include "proto/QuestDestroyEntityRsp.pb.h"
#include "proto/AddQuestContentProgressReq.pb.h"
#include "proto/AddQuestContentProgressRsp.pb.h"
#include "proto/GetQuestTalkHistoryReq.pb.h"
#include "proto/GetQuestTalkHistoryRsp.pb.h"
#include "proto/LogTalkNotify.pb.h"
#include "proto/CutSceneFinishNotify.pb.h"
#include "proto/FinishedParentQuestUpdateNotify.pb.h"
#include "proto/EvtBeingHitNotify.pb.h"
#include "proto/BeginCameraSceneLookNotify.pb.h"
#include "proto/EndCameraSceneLookNotify.pb.h"
#include "proto/CutSceneBeginNotify.pb.h"
#include "proto/CutSceneEndNotify.pb.h"
#include "proto/EvtAnimatorStateChangedNotify.pb.h"
#include "proto/EvtAnimatorParameterNotify.pb.h"
#include "proto/EvtFaceToDirNotify.pb.h"
#include "proto/EvtFaceToEntityNotify.pb.h"
#include "proto/MonsterForceAlertNotify.pb.h"
#include "proto/SceneAreaWeatherNotify.pb.h"
#include "proto/AvatarDelNotify.pb.h"
#include "proto/PlayerPropNotify.pb.h"
#include "proto/QuestListNotify.pb.h"
#include "proto/QuestListUpdateNotify.pb.h"
#include "proto/SceneReliquaryInfo.pb.h"
#include "proto/SceneWeaponInfo.pb.h"
#include "proto/ShopGoods.pb.h"
#include "proto/StoreWeightLimitNotify.pb.h"
#include "proto/SceneTransToPointReq.pb.h"
#include "proto/SceneTransToPointRsp.pb.h"
#include "proto/SceneEntityMoveReq.pb.h"
#include "proto/Vector.pb.h"
#include "proto/WearEquipReq.pb.h"
#include "proto/WearEquipRsp.pb.h"
#include "proto/TakeoffEquipReq.pb.h"
#include "proto/TakeoffEquipRsp.pb.h"
#include "proto/SetUpAvatarTeamReq.pb.h"
#include "proto/SetUpAvatarTeamRsp.pb.h"
#include "proto/AvatarTeamUpdateNotify.pb.h"
#include "proto/ClientScriptEventNotify.pb.h"
#include "proto/ChangeGameTimeReq.pb.h"
#include "proto/ChangeGameTimeRsp.pb.h"
#include "proto/SceneTimeNotify.pb.h"
#include "proto/PlayerGameTimeNotify.pb.h"
#include "proto/PersonalSceneJumpReq.pb.h"
#include "proto/PersonalSceneJumpRsp.pb.h"
#include "proto/AllSeenMonsterNotify.pb.h"
#include "proto/DungeonEntryInfoReq.pb.h"
#include "proto/DungeonEntryInfoRsp.pb.h"
#include "proto/DungeonEntryInfo.pb.h"
#include "proto/PlayerEnterDungeonReq.pb.h"
#include "proto/PlayerEnterDungeonRsp.pb.h"
#include "proto/PlayerQuitDungeonReq.pb.h"
#include "proto/PlayerQuitDungeonRsp.pb.h"
#include "proto/DungeonPlayerDieReq.pb.h"
#include "proto/DungeonPlayerDieRsp.pb.h"
#include "proto/cmdids.hpp"

 
#include "game_enums.hpp"
#include "game_data.hpp"
#include "packet.hpp"
#include "log.hpp"
#include "vec.hpp"
#include "dispatch.hpp"
#include "configfile.hpp"

const char *const HISTORY_FILE_NAME = ".sloppy_history";

 
const int PLAYER_PEER_ID = 0;
const int PLAYER_TEAM_ID = 1;

 
const int STORE_WEIGHT_LIMIT = 1234567;

const float GROUP_LOAD_DISTANCE = 100.0f;
const float GROUP_UNLOAD_DISTANCE = 120.0f;

std::atomic_int last_guid{0};
std::recursive_mutex player_state_mutex;
volatile std::sig_atomic_t stop_requested = 0;
int get_next_guid() {
	if (last_guid >= std::numeric_limits<int>::max() - 1) throw std::runtime_error("GUID range exhausted");
	return ++last_guid;
}

inline bool is_valid_runtime_id_category(RuntimeIDCategory cat) {
	return (cat >= 1 && cat <= 4) || (cat >= 15 && cat <= 21);
}

 
int make_entity_id(RuntimeIDCategory cat, int peer_id, int sequence) {
	assert(is_valid_runtime_id_category(cat));
	bool is_synced = false;
	return ((cat << RuntimeIDBits::RUNTIME_ID_CATEGORY_SHIFT) & RuntimeIDBits::RUNTIME_ID_CATEGORY_MASK) |
		((peer_id << RuntimeIDBits::RUNTIME_ID_PEER_SHIFT) & RuntimeIDBits::RUNTIME_ID_PEER_MASK) |
		((is_synced << RuntimeIDBits::RUNTIME_ID_IS_SYNCED_SHIFT) & RuntimeIDBits::RUNTIME_ID_IS_SYNCED_MASK) |
		((sequence << RuntimeIDBits::RUNTIME_ID_SEQUENCE_SHIFT) & RuntimeIDBits::RUNTIME_ID_SEQUENCE_MASK);
}

int get_next_runtime_entity_id(RuntimeIDCategory cat) {
	static std::atomic_int seq[21];
	assert(is_valid_runtime_id_category(cat));
	return make_entity_id(cat, PLAYER_PEER_ID, ++seq[cat]);
}

bool is_safe_motion_state(MotionState state) {
	switch (state) {
		case MotionState::MOTION_RESET:
		case MotionState::MOTION_STANDBY:
		case MotionState::MOTION_STANDBY_MOVE:
		case MotionState::MOTION_WALK:
		case MotionState::MOTION_RUN:
		case MotionState::MOTION_DASH:
			return true;
		default:
			return false;
	}
}

struct YSPlayer;
struct YSConnection;
 
 
namespace gameplay_runtime { static int current_stamina=15000; static int max_stamina(); static bool heal_party(); }
namespace statue_points {void on_reach(int,const Vec3f&); bool near_point(int,int,const Vec3f&,float);}
namespace playback { void tick(); }
namespace native_story {
  void tick();void fill_quest(Quest *,int,int);void event(int,int,int);void on_login();
  bool handle_talk(YSConnection *,const NpcTalkReq *);
  void progress_request(YSConnection *,const AddQuestContentProgressReq *);
  void talk_history(YSConnection *,const GetQuestTalkHistoryReq *);
  void create_entity(YSConnection *,const QuestCreateEntityReq *);
  void destroy_entity(YSConnection *,const QuestDestroyEntityReq *);
  void log_talk(YSConnection *,const LogTalkNotify *);
  void cutscene_finished(YSConnection *,const CutSceneFinishNotify *);
}
namespace devtools {
  void record(const std::string &,const std::string &);
  void on_packet(const char *,const std::string &,unsigned short);
  void on_damage(int,float);
  void on_entity(const char *,int);
  void tick();
  void handle_talk(YSConnection *,const NpcTalkReq *);
}

struct YSPlayerItem {
	 
	int guid = 0;
	int item_id = 0;
	struct {
		int count = 1;
	} material;
	struct {
		int level = 1;
		int exp = 1;
		int promote_level = 0;
	} weapon;
	struct {
		int level = 0;
		int exp = 1;
		int promote_level = 0;
		int main_prop_id = 10001;  
		std::vector<int> append_prop_ids;  
	} reliquary;

	 
	const exceloutput::ItemData *get_excel() const;
	void make_item_proto(Item *item) const;
};

struct YSRuntimeEntity {
	struct None {};
	struct Gadget {
		int config_id = 0;
		int gadget_id = 0;
		GadgetState gadget_state = GadgetState::GADGET_STATE_Default;
		int route_id = 0;

		const exceloutput::GadgetData *get_excel() const;
	};
	struct Monster {
		int config_id = 0;
		int monster_id = 0;
		std::vector<int> weapon_gadget_ids;

		const exceloutput::MonsterData *get_excel() const;
	};
	struct Npc {
		int npc_id = 0;

		const exceloutput::NpcData *get_excel() const;
	};

	int runtime_entity_id = 0;
	ProtEntityType entity_type = ProtEntityType::PROT_ENTITY_NONE;
	bool alive = true;
	float current_hp = 1000.0f, max_hp = 1000.0f;
	Vec3f pos;
	Vec3f rot;
	int belong_group_id = 0;
	 
	bool has_sent_appear = false;

	std::variant<None, Gadget, Monster, Npc> var = None();

	 
	inline Gadget *gadget() { return &std::get<Gadget>(this->var); }
	inline Monster *monster() { return &std::get<Monster>(this->var); }
	inline Npc *npc() { return &std::get<Npc>(this->var); }
	inline const Gadget *gadget() const { return &std::get<Gadget>(this->var); }
	inline const Monster *monster() const { return &std::get<Monster>(this->var); }
	inline const Npc *npc() const { return &std::get<Npc>(this->var); }
	void make_scene_entity_info_proto(SceneEntityInfo *sceneentityinfo) const;
};

struct YSAvatar {
	 
	YSPlayer *owning_player = NULL;
	int avatar_entity_id = 0;
	int weapon_entity_id = 0;
     
    float current_hp = -1.0f;

	 
	int avatar_id = 0;
	int avatar_guid = 0;
	int level = 1, exp = 1, promote_level = 0;
	int skill_depot_id = 0;
	int weapon_guid = 0;
	int reliquary_bracer_guid = 0;
	int reliquary_dress_guid = 0;
	int reliquary_shoes_guid = 0;
	int reliquary_ring_guid = 0;
	int reliquary_necklace_guid = 0;
	std::vector<int> talent_ids;
	 
	std::unordered_map<uint32_t,float> lab_fight_overrides;

	 
	const exceloutput::AvatarData *get_excel() const;
	void fill_avatar_props(google::protobuf::Map<uint32_t, PropValue> *prop_map) const;
	void fill_avatar_fight_props(google::protobuf::Map<uint32_t, float> *fight_prop_map) const;
	void make_scene_entity_info_proto(SceneEntityInfo *sceneentityinfo) const;
	void make_scene_weapon_info_proto(SceneWeaponInfo *sceneweaponinfo, const YSPlayerItem *item, int weapon_gadget_id) const;
	void make_scene_reliquary_info_proto(SceneReliquaryInfo *scenereliquaryinfo, const YSPlayerItem *item) const;
	int get_equip_guid_by_slot(EquipType equip_type);
	void set_equip_guid_by_slot(EquipType equip_type, int guid);
	void do_equip(YSPlayerItem *item);
	void do_unequip(EquipType equip_type);
	void recalc_talent_ids();
};

struct YSLocation {
	int sceneid = 1001;
	Vec3f pos;
	Vec3f rot;
	MotionState motionstate = MotionState::MOTION_NONE;
};

enum class SceneLoadState {
	 
	 
	 
	DONE,
	 
	 
	 
	LOADING_NEW_SCENE,
	 
	 
	 
	LOADING_SAME_SCENE
};

 
struct YSPlayer {
	 
	YSConnection *conn = nullptr;
	SceneLoadState current_scene_load_state = SceneLoadState::LOADING_NEW_SCENE;
	bool has_sent_avatardatanotify = false;
	YSLocation current_location;
	YSLocation safe_location;
	YSLocation return_location;
	std::unordered_map<int, YSRuntimeEntity> scene_entities;
	int team_entity_id = 0;
	std::unordered_set<int> loaded_groups;

	 
	 
	 
	std::unordered_map<int, YSAvatar> avatars;
	std::unordered_map<int, int> equips_ref;  
	std::unordered_map<int, int> avatars_by_id_ref;  
	std::vector<int> team_avatars;
	int team_current_avatar_guid = 0;
	std::unordered_map<int, YSPlayerItem> items;
	int adventure_rank = 20, adventure_exp = 0, mora = 1, primogems = 1;
	int game_time = 18000;
	std::unordered_map<int, int> quest_states;
    std::string native_story_state;
    int statue_city_level=1, statue_city_crystals=0;  

	 
	YSAvatar *get_current_avatar();
	YSAvatar *get_avatar_by_avatar_id(int avatar_id);
	YSAvatar *get_avatar_by_guid(int guid);
	void fill_player_props(google::protobuf::Map<uint32_t, PropValue> *prop_map);
	YSAvatar *add_avatar(int avatar_id);
	void remove_avatar(int guid);
	YSPlayerItem *add_item(int item_id);
	YSRuntimeEntity *scene_spawn_gadget(int gadget_id);
	YSRuntimeEntity *scene_spawn_monster(int monster_id);
	YSRuntimeEntity *scene_spawn_npc(int npc_id);
	void scene_despawn_entity(int entity_id);
	void switch_avatar(int guid);
	void make_player_enter_scene_notify_proto(PlayerEnterSceneNotify *playerenterscenenotify, EnterType entertype, int prev_sceneid);
	void enter_scene(int sceneid, Vec3f pos, Vec3f rot);
	void enter_scene_spawn(int sceneid);
	void scene_flush_entities();
	void changed_position();  
	void scene_load_group(const luares::SceneGroup *group);
	void scene_unload_group(const luares::SceneGroup *group);
};

struct YSConnection {
	ENetPeer *peer = NULL;
	YSPlayer *player = NULL;

	void send_packet(const google::protobuf::Message *body);
	template <typename P>
	void send_empty_rsp_with_retcode(Retcode retcode);
};

 
 
 

void pb_make_vector(Vector *to, const Vec3f *from) {
	to->set_x(from->x);
	to->set_y(from->y);
	to->set_z(from->z);
}
Vec3f pb_convert_vector(const Vector *from) {
	Vec3f v;
	v.x = from->x();
	v.y = from->y();
	v.z = from->z();
	return v;
}
void pb_add_prop_pair(google::protobuf::Map<uint32_t, PropValue> *map, PropType prop_type, uint32_t value) {
	PropValue *propvalue = &(*map)[prop_type];
	propvalue->set_type(prop_type);
	propvalue->set_val(value);
	propvalue->set_ival(value);
}

 
 
 

#define COLOR_CLIENT_TO_SERVER "\x1b[38;5;111m"
#define COLOR_SERVER_TO_CLIENT "\x1b[38;5;215m"
#define COLOR_RESET "\x1b[0m"

std::unordered_set<unsigned short> dont_log_cmds = { CMD_ID_PingReq, CMD_ID_SceneEntityMoveReq, CMD_ID_EvtAnimatorParameterNotify, CMD_ID_EntityForceSyncReq, CMD_ID_SceneAvatarStaminaStepReq, CMD_ID_EvtFaceToDirNotify, CMD_ID_EvtAvatarUpdateFocusNotify, CMD_ID_AbilityInvocationsNotify, CMD_ID_AbilityInvocationFixedNotify, CMD_ID_ClientAbilityInitFinishNotify, CMD_ID_PingRsp, CMD_ID_PlayerStoreNotify, CMD_ID_EvtSetAttackTargetNotify, CMD_ID_EvtBeingHitNotify, CMD_ID_EvtEntityRenderersChangedNotify, CMD_ID_SceneEntityDrownReq };

void YSConnection::send_packet(const google::protobuf::Message *body) {
	const cmdids::CmdIdDetail *detail = cmdids::cmd_name_to_detail[std::string(body->GetTypeName())];
	ENetPacket *packet = encode_packet(detail->cmdid, body);
	if (detail->enet_is_reliable) {
		packet->flags |= ENET_PACKET_FLAG_RELIABLE;
	}

	enet_peer_send(this->peer, detail->enet_channel_id, packet);
	devtools::on_packet("S>C",detail->name,detail->cmdid);

	if (dont_log_cmds.find(detail->cmdid) == dont_log_cmds.end()) {
		std::string json_string;
		google::protobuf::util::MessageToJsonString(*body, &json_string);
		sloppy_log(COLOR_SERVER_TO_CLIENT "[server->client] %hu %s %s" COLOR_RESET, detail->cmdid, detail->name.c_str(), json_string.c_str());
	}
}
template <typename P>
void YSConnection::send_empty_rsp_with_retcode(Retcode retcode) {
	P rsp;
	rsp.set_retcode(retcode);
	this->send_packet(&rsp);
}

 
 
 

YSAvatar *YSPlayer::get_current_avatar() {
	return &this->avatars.at(this->team_current_avatar_guid);
}
YSAvatar *YSPlayer::get_avatar_by_avatar_id(int avatar_id) {
	int guid = this->avatars_by_id_ref.at(avatar_id);
	return &this->avatars.at(guid);
}
YSAvatar *YSPlayer::get_avatar_by_guid(int guid) {
	return &this->avatars.at(guid);
}
void YSPlayer::fill_player_props(google::protobuf::Map<uint32_t, PropValue> *prop_map) {
	 
	pb_add_prop_pair(prop_map, PropType::PROP_LAST_CHANGE_AVATAR_TIME, 0);
	pb_add_prop_pair(prop_map, PropType::PROP_IS_FLYABLE, 1);
	pb_add_prop_pair(prop_map, PropType::PROP_IS_WEATHER_LOCKED, 0);
	pb_add_prop_pair(prop_map, PropType::PROP_IS_GAME_TIME_LOCKED, 0);
	pb_add_prop_pair(prop_map, PropType::PROP_IS_TRANSFERABLE, 1);
	pb_add_prop_pair(prop_map, PropType::PROP_MAX_STAMINA, gameplay_runtime::max_stamina());
	pb_add_prop_pair(prop_map, PropType::PROP_CUR_PERSIST_STAMINA, sloppy_cfg.free_stamina ? gameplay_runtime::max_stamina() : gameplay_runtime::current_stamina);
	pb_add_prop_pair(prop_map, PropType::PROP_CUR_TEMPORARY_STAMINA, sloppy_cfg.free_stamina ? gameplay_runtime::max_stamina() : gameplay_runtime::current_stamina);
	pb_add_prop_pair(prop_map, PropType::PROP_PLAYER_LEVEL, adventure_rank);
	pb_add_prop_pair(prop_map, PropType::PROP_PLAYER_EXP, adventure_exp);
	pb_add_prop_pair(prop_map, PropType::PROP_PLAYER_HCOIN, mora);
	pb_add_prop_pair(prop_map, PropType::PROP_PLAYER_SCOIN, primogems);
	pb_add_prop_pair(prop_map, PropType::PROP_IS_WORLD_ENTERABLE, 1);
	pb_add_prop_pair(prop_map, PropType::PROP_IS_MP_MODE_AVAILABLE, 1);
}

void YSPlayer::make_player_enter_scene_notify_proto(PlayerEnterSceneNotify *playerenterscenenotify, EnterType entertype, int prev_sceneid) {
	playerenterscenenotify->set_sceneid(this->current_location.sceneid);
	if (this->current_location.sceneid != prev_sceneid) {
		playerenterscenenotify->set_prevsceneid(prev_sceneid);
		playerenterscenenotify->mutable_prevpos();
	}
	pb_make_vector(playerenterscenenotify->mutable_pos(), &this->current_location.pos);
	playerenterscenenotify->set_scenebegintime(0);
	playerenterscenenotify->set_type(entertype);
	playerenterscenenotify->set_targetuid(sloppy_cfg.player_uid);
}

void YSPlayer::enter_scene(int sceneid, Vec3f pos, Vec3f rot) {
	int prev_sceneid = this->current_location.sceneid;
	this->current_location.sceneid = sceneid;
	this->current_location.pos = pos;
	this->current_location.rot = rot;

	EnterType entertype;
	if (this->current_location.sceneid != prev_sceneid) {
		 
		entertype = EnterType::ENTER_JUMP;
		this->current_scene_load_state = SceneLoadState::LOADING_NEW_SCENE;

		load_scene_script_data(sceneid);
		this->loaded_groups.clear();
		this->scene_entities.clear();
	} else {
		 
		entertype = EnterType::ENTER_GOTO;
		this->current_scene_load_state = SceneLoadState::LOADING_SAME_SCENE;
	}

	this->changed_position();

	PlayerEnterSceneNotify playerenterscenenotify;
	this->make_player_enter_scene_notify_proto(&playerenterscenenotify, entertype, prev_sceneid);
	conn->send_packet(&playerenterscenenotify);
}

void YSPlayer::enter_scene_spawn(int sceneid) {
	load_scene_script_data(sceneid);

	Vec3f spawn_pos;
	Vec3f spawn_rot;
	try {
		luares::SceneConfig *config = &luares::scene_configs.at(sceneid);
		spawn_pos = config->born_pos;
		spawn_rot = config->born_rot;
	} catch (std::out_of_range &) {
		sloppy_log("warn: no spawn point for scene %d, using (0, 300, 0)", sceneid);
		spawn_pos.y = 300.0f;
	}

	this->enter_scene(sceneid, spawn_pos, spawn_rot);
}

float distance(const Vec3f v1, const Vec3f v2) {
	float dx = v2.x - v1.x;
	float dy = v2.y - v1.y;
	float dz = v2.z - v1.z;
	return sqrtf((dx * dx) + (dy * dy) + (dz * dz));
}

 
void YSPlayer::changed_position() {
	if (is_safe_motion_state(this->current_location.motionstate)) {
		this->safe_location = this->current_location;
	}

	const luares::SceneConfig *scene_config;
	try {
		scene_config = &luares::scene_configs.at(this->current_location.sceneid);
	} catch (std::out_of_range &) {
		return;
	}

	for (const auto &it : scene_config->blocks) {
		const luares::SceneBlock *block = &it.second;
		for (const auto &it : block->groups) {
			const luares::SceneGroup *group = &it.second;

			auto it2 = this->loaded_groups.find(group->id);
			if (it2 != this->loaded_groups.end()) {
				 
				if (distance(this->current_location.pos, group->pos) > GROUP_UNLOAD_DISTANCE) {
					 
					this->scene_unload_group(group);
					it2 = this->loaded_groups.erase(it2);
				}
			} else {
				 
				if (distance(this->current_location.pos, group->pos) < GROUP_LOAD_DISTANCE) {
					 
					this->scene_load_group(group);
					this->loaded_groups.emplace(group->id);
				}
			}
		}
	}

	this->scene_flush_entities();
}

void YSPlayer::scene_load_group(const luares::SceneGroup *group) {
	sloppy_log("loading group id %d", group->id);

	for (const auto &it : group->gadgets) {
		const luares::SceneEntity *gadget = &it;

		YSRuntimeEntity *entity = this->scene_spawn_gadget(gadget->gadget.gadget_id);
		entity->belong_group_id = group->id;
		entity->pos = gadget->pos;
		entity->rot = gadget->rot;
		YSRuntimeEntity::Gadget *entity_gadget = entity->gadget();
		entity_gadget->config_id = gadget->config_id;
		entity_gadget->gadget_state = gadget->gadget.state;
		entity_gadget->route_id = gadget->gadget.route_id;
	}

	for (const auto &it : group->monsters) {
		const luares::SceneEntity *monster = &it;

		YSRuntimeEntity *entity = this->scene_spawn_monster(monster->monster.monster_id);
		entity->belong_group_id = group->id;
		entity->pos = monster->pos;
		entity->rot = monster->rot;
		YSRuntimeEntity::Monster *entity_monster = entity->monster();
		entity_monster->config_id = monster->config_id;
	}

	for (const auto &it : group->npcs) {
		const luares::SceneEntity *npc = &it;

		YSRuntimeEntity *entity = this->scene_spawn_npc(npc->npc.npc_id);
		entity->belong_group_id = group->id;
		entity->pos = npc->pos;
		entity->rot = npc->rot;
	}
}

void YSPlayer::scene_unload_group(const luares::SceneGroup *group) {
	sloppy_log("unloading group id %d", group->id);
	for (auto &it : this->scene_entities) {
		const YSRuntimeEntity *entity = &it.second;
		if (entity->belong_group_id == group->id) {
			this->scene_despawn_entity(entity->runtime_entity_id);
		}
	}
}

void YSPlayer::scene_flush_entities() {
	if (this->current_scene_load_state == SceneLoadState::LOADING_NEW_SCENE) {
		return;
	}

	SceneEntityAppearNotify appearnotify;
	SceneEntityDisappearNotify disappearnotify;

	for (auto it = this->scene_entities.begin(); it != this->scene_entities.end();) {
		int entity_id = it->first;
		YSRuntimeEntity *entity = &it->second;

		if (entity->alive) {
			if (this->current_scene_load_state == SceneLoadState::DONE && !entity->has_sent_appear) {
				 
				entity->make_scene_entity_info_proto(appearnotify.add_entitylist());
                devtools::on_entity("appear",entity_id);
				entity->has_sent_appear = true;
			}
		} else {
			 
			if (entity->has_sent_appear) {
				disappearnotify.add_entitylist(entity_id);
			}
            devtools::on_entity("disappear",entity_id);
			it = this->scene_entities.erase(it);
			continue;
		}
		it++;
	}

	if (appearnotify.entitylist_size() > 0) {
		appearnotify.set_appeartype(VisionType::VISION_MEET);
		this->conn->send_packet(&appearnotify);
	}
	if (disappearnotify.entitylist_size() > 0) {
		disappearnotify.set_disappeartype(VisionType::VISION_MISS);
		this->conn->send_packet(&disappearnotify);
	}
}

 
 
 

const exceloutput::ItemData *YSPlayerItem::get_excel() const {
	return &exceloutput::item_datas.at(this->item_id);
}

void YSPlayerItem::make_item_proto(Item *item) const {
	item->set_itemid(this->item_id);
	item->set_guid(this->guid);

	switch (this->get_excel()->type) {
		case ItemType::ITEM_NONE:
		case ItemType::ITEM_VIRTUAL:
			break;
		case ItemType::ITEM_MATERIAL: {
			Material *material = item->mutable_material();
			material->set_count(this->material.count);
			break;
		}
		case ItemType::ITEM_RELIQUARY: {
			Reliquary *reliquary = item->mutable_equip()->mutable_reliquary();
			reliquary->set_level(this->reliquary.level);
			reliquary->set_exp(this->reliquary.exp);
			reliquary->set_promotelevel(this->reliquary.promote_level);
			reliquary->set_mainpropid(this->reliquary.main_prop_id);
			for (const int value : this->reliquary.append_prop_ids) {
				reliquary->add_appendpropidlist(value);
			}
			break;
		}
		case ItemType::ITEM_WEAPON: {
			Weapon *weapon = item->mutable_equip()->mutable_weapon();
			weapon->set_level(this->weapon.level);
			weapon->set_exp(this->weapon.exp);
			weapon->set_promotelevel(this->weapon.promote_level);
			break;
		}
	}
}

 
 
 

void YSRuntimeEntity::make_scene_entity_info_proto(SceneEntityInfo *sceneentityinfo) const {
	sceneentityinfo->set_entitytype(this->entity_type);
	sceneentityinfo->set_entityid(this->runtime_entity_id);
	pb_make_vector(sceneentityinfo->mutable_motioninfo()->mutable_pos(), &this->pos);
	pb_make_vector(sceneentityinfo->mutable_motioninfo()->mutable_rot(), &this->rot);
	sceneentityinfo->set_lifestate(LifeState::LIFE_ALIVE);
	sceneentityinfo->mutable_abilityinfo()->set_isinited(false);
	switch (this->entity_type) {
		case ProtEntityType::PROT_ENTITY_GADGET: {
			const YSRuntimeEntity::Gadget *entity_gadget = this->gadget();
			const exceloutput::GadgetData *excel_gadget = entity_gadget->get_excel();

			SceneGadgetInfo *gadgetinfo = sceneentityinfo->mutable_gadget();
			gadgetinfo->set_configid(entity_gadget->config_id);
			gadgetinfo->set_gadgetid(entity_gadget->gadget_id);
			gadgetinfo->set_gadgetstate(entity_gadget->gadget_state);
			gadgetinfo->set_isenableinteract(true);
			gadgetinfo->set_authoritypeerid(PLAYER_PEER_ID);
			switch (excel_gadget->entity_type) {
				case EntityType::ENTITY_GatherPoint: {
					 
					break;
				}
				case EntityType::ENTITY_Platform: {
					gadgetinfo->mutable_platform()->set_routeid(entity_gadget->route_id);
					gadgetinfo->mutable_platform()->set_isstarted(true);
					break;
				}
				default:
					break;
			}
			break;
		}
		case ProtEntityType::PROT_ENTITY_MONSTER: {
			const YSRuntimeEntity::Monster *entity_monster = this->monster();

			(*sceneentityinfo->mutable_fightpropmap())[FightPropType::FIGHT_PROP_CUR_HP] = this->current_hp;
			(*sceneentityinfo->mutable_fightpropmap())[FightPropType::FIGHT_PROP_MAX_HP] = this->max_hp;
			SceneMonsterInfo *monsterinfo = sceneentityinfo->mutable_monster();
			monsterinfo->set_configid(entity_monster->config_id);
			monsterinfo->set_monsterid(entity_monster->monster_id);
			monsterinfo->set_authoritypeerid(PLAYER_PEER_ID);
			for (int gadget_id : entity_monster->weapon_gadget_ids) {
				 
				SceneWeaponInfo *weaponinfo = monsterinfo->add_weaponlist();
				weaponinfo->set_gadgetid(gadget_id);
				weaponinfo->mutable_abilityinfo()->set_isinited(false);
			}
			break;
		}
		case ProtEntityType::PROT_ENTITY_NPC: {
			const YSRuntimeEntity::Npc *entity_npc = this->npc();

			SceneNpcInfo *npcinfo = sceneentityinfo->mutable_npc();
			npcinfo->set_npcid(entity_npc->npc_id);
			break;
		}
		default:
			break;
	}
}

const exceloutput::GadgetData *YSRuntimeEntity::Gadget::get_excel() const {
	return &exceloutput::gadget_datas.at(this->gadget_id);
}
const exceloutput::MonsterData *YSRuntimeEntity::Monster::get_excel() const {
	return &exceloutput::monster_datas.at(this->monster_id);
}
const exceloutput::NpcData *YSRuntimeEntity::Npc::get_excel() const {
	return &exceloutput::npc_datas.at(this->npc_id);
}

 
 
 

void YSAvatar::fill_avatar_props(google::protobuf::Map<uint32_t, PropValue> *prop_map) const {
	 
	pb_add_prop_pair(prop_map, PropType::PROP_EXP, exp);
	pb_add_prop_pair(prop_map, PropType::PROP_BREAK_LEVEL, promote_level);
	pb_add_prop_pair(prop_map, PropType::PROP_LEVEL, level);
}

namespace gameplay_runtime {
static bool initialized=false;
static std::chrono::steady_clock::time_point last_stamina_regen=std::chrono::steady_clock::now();
static gameplay_rules::Stats stats(const YSAvatar &a) {
    if(sloppy_cfg.god_mode)return {sloppy_cfg.hp,sloppy_cfg.attack,sloppy_cfg.defense};
    const auto &d=*a.get_excel();
    const auto it=exceloutput::avatar_curve_multipliers.find(a.level);
    auto mult=[&](int curve){
        if(it==exceloutput::avatar_curve_multipliers.end())return 1.0f;
        const auto jt=it->second.find(curve);
        return jt==it->second.end()?1.0f:jt->second;
    };
    return gameplay_rules::calculate(d.base_hp,d.base_attack,d.base_defense,a.level,
                  mult(d.hp_curve),mult(d.attack_curve),mult(d.defense_curve));
}
}
void YSAvatar::fill_avatar_fight_props(google::protobuf::Map<uint32_t, float> *fight_prop_map) const {
    const auto s=gameplay_runtime::stats(*this);
    auto put=[&](FightPropType p, float v){(*fight_prop_map)[p]=v;};
    put(FightPropType::FIGHT_PROP_BASE_HP,s.hp);
    put(FightPropType::FIGHT_PROP_HP,s.hp);
    put(FightPropType::FIGHT_PROP_HP_PERCENT,0);
    put(FightPropType::FIGHT_PROP_BASE_ATTACK,s.attack);
    put(FightPropType::FIGHT_PROP_ATTACK,s.attack);
    put(FightPropType::FIGHT_PROP_ATTACK_PERCENT,0);
    put(FightPropType::FIGHT_PROP_BASE_DEFENSE,s.defense);
    put(FightPropType::FIGHT_PROP_DEFENSE,s.defense);
    put(FightPropType::FIGHT_PROP_DEFENSE_PERCENT,0);
    put(FightPropType::FIGHT_PROP_CHARGE_EFFICIENCY,1);
    put(FightPropType::FIGHT_PROP_MAX_HP,s.hp);
    put(FightPropType::FIGHT_PROP_CUR_HP,current_hp<0? s.hp:std::clamp(current_hp,0.0f,s.hp));
    put(FightPropType::FIGHT_PROP_CUR_ATTACK,s.attack);
    put(FightPropType::FIGHT_PROP_CUR_DEFENSE,s.defense);
    put(FightPropType::FIGHT_PROP_CUR_SPEED,0);
    for(const auto p:{FightPropType::FIGHT_PROP_CUR_FIRE_ENERGY,
        FightPropType::FIGHT_PROP_CUR_ELEC_ENERGY,FightPropType::FIGHT_PROP_CUR_WATER_ENERGY,
        FightPropType::FIGHT_PROP_CUR_GRASS_ENERGY,FightPropType::FIGHT_PROP_CUR_WIND_ENERGY,
        FightPropType::FIGHT_PROP_CUR_ICE_ENERGY,FightPropType::FIGHT_PROP_CUR_ROCK_ENERGY,
        FightPropType::FIGHT_PROP_MAX_FIRE_ENERGY,FightPropType::FIGHT_PROP_MAX_ELEC_ENERGY,
        FightPropType::FIGHT_PROP_MAX_WATER_ENERGY,FightPropType::FIGHT_PROP_MAX_GRASS_ENERGY,
        FightPropType::FIGHT_PROP_MAX_WIND_ENERGY,FightPropType::FIGHT_PROP_MAX_ICE_ENERGY,
        FightPropType::FIGHT_PROP_MAX_ROCK_ENERGY}) put(p,100);
    for(const auto &entry:lab_fight_overrides)(*fight_prop_map)[entry.first]=entry.second;
}


void YSAvatar::make_scene_entity_info_proto(SceneEntityInfo *sceneentityinfo) const {
	 
	 

	const YSPlayerItem *weapon_item = &this->owning_player->items.at(this->weapon_guid);
	int weapon_gadget_id = weapon_item->get_excel()->weapon.gadget_id;

	sceneentityinfo->set_entitytype(ProtEntityType::PROT_ENTITY_AVATAR);
	sceneentityinfo->set_entityid(this->avatar_entity_id);
	sceneentityinfo->mutable_abilityinfo()->set_isinited(false);
	MotionInfo *motioninfo = sceneentityinfo->mutable_motioninfo();
	pb_make_vector(motioninfo->mutable_pos(), &this->owning_player->current_location.pos);
	pb_make_vector(motioninfo->mutable_rot(), &this->owning_player->current_location.rot);
	motioninfo->mutable_speed();
	motioninfo->set_state(MotionState::MOTION_STANDBY);
	sceneentityinfo->set_lifestate(LifeState::LIFE_ALIVE);
	this->fill_avatar_props(sceneentityinfo->mutable_propmap());
	this->fill_avatar_fight_props(sceneentityinfo->mutable_fightpropmap());
	SceneAvatarInfo *sceneavatarinfo = sceneentityinfo->mutable_avatar();
	sceneavatarinfo->set_uid(sloppy_cfg.player_uid);
	sceneavatarinfo->set_avatarid(this->avatar_id);
	sceneavatarinfo->set_guid(this->avatar_guid);
	sceneavatarinfo->set_peerid(PLAYER_PEER_ID);
	sceneavatarinfo->add_equipidlist(weapon_item->item_id);
	sceneavatarinfo->set_skilldepotid(this->skill_depot_id);
	this->make_scene_weapon_info_proto(sceneavatarinfo->mutable_weapon(), weapon_item, weapon_gadget_id);

	auto add_reliquary_equip = [&](int guid) -> void {
		if (guid != 0) {
			const YSPlayerItem *item = &this->owning_player->items.at(guid);
			sceneavatarinfo->add_equipidlist(item->item_id);
			this->make_scene_reliquary_info_proto(sceneavatarinfo->add_reliquarylist(), item);
		}
	};
	add_reliquary_equip(this->reliquary_bracer_guid);
	add_reliquary_equip(this->reliquary_dress_guid);
	add_reliquary_equip(this->reliquary_shoes_guid);
	add_reliquary_equip(this->reliquary_ring_guid);
	add_reliquary_equip(this->reliquary_necklace_guid);

	for (int talent_id : this->talent_ids) {
		sceneavatarinfo->add_talentidlist(talent_id);
	}
}

void YSAvatar::make_scene_weapon_info_proto(SceneWeaponInfo *sceneweaponinfo, const YSPlayerItem *item, int weapon_gadget_id) const {
	sceneweaponinfo->set_entityid(this->weapon_entity_id);
	sceneweaponinfo->set_gadgetid(weapon_gadget_id);
	sceneweaponinfo->set_itemid(item->item_id);
	sceneweaponinfo->set_guid(item->guid);
	sceneweaponinfo->set_level(item->weapon.level);
	sceneweaponinfo->set_promotelevel(item->weapon.promote_level);
}

void YSAvatar::make_scene_reliquary_info_proto(SceneReliquaryInfo *scenereliquaryinfo, const YSPlayerItem *item) const {
	scenereliquaryinfo->set_itemid(item->item_id);
	scenereliquaryinfo->set_guid(item->guid);
	scenereliquaryinfo->set_level(item->reliquary.level);
	scenereliquaryinfo->set_promotelevel(item->reliquary.promote_level);
}

int YSAvatar::get_equip_guid_by_slot(EquipType equip_type) {
	switch (equip_type) {
		case EquipType::EQUIP_WEAPON: return this->weapon_guid;
		case EquipType::EQUIP_BRACER: return this->reliquary_bracer_guid;
		case EquipType::EQUIP_DRESS: return this->reliquary_dress_guid;
		case EquipType::EQUIP_SHOES: return this->reliquary_shoes_guid;
		case EquipType::EQUIP_RING: return this->reliquary_ring_guid;
		case EquipType::EQUIP_NECKLACE: return this->reliquary_necklace_guid;
		default: return 0;
	}
}

void YSAvatar::set_equip_guid_by_slot(EquipType equip_type, int guid) {
	int prev_guid = this->get_equip_guid_by_slot(equip_type);
	if (prev_guid != 0) {
		this->owning_player->equips_ref.erase(prev_guid);
	}
	this->owning_player->equips_ref.insert({ guid, this->avatar_guid });
	switch (equip_type) {
		case EquipType::EQUIP_WEAPON: this->weapon_guid = guid; break;
		case EquipType::EQUIP_BRACER: this->reliquary_bracer_guid = guid; break;
		case EquipType::EQUIP_DRESS: this->reliquary_dress_guid = guid; break;
		case EquipType::EQUIP_SHOES: this->reliquary_shoes_guid = guid; break;
		case EquipType::EQUIP_RING: this->reliquary_ring_guid = guid; break;
		case EquipType::EQUIP_NECKLACE: this->reliquary_necklace_guid = guid; break;
		default: break;
	}
}

void YSAvatar::do_equip(YSPlayerItem *item) {
	const exceloutput::ItemData *excel_item = &exceloutput::item_datas.at(item->item_id);

	AvatarEquipChangeNotify notify;
	notify.set_avatarguid(this->avatar_guid);
	notify.set_equiptype(excel_item->equip_type);
	notify.set_itemid(item->item_id);
	notify.set_equipguid(item->guid);
	switch (excel_item->type) {
		case ItemType::ITEM_WEAPON:
			this->make_scene_weapon_info_proto(notify.mutable_weapon(), item, excel_item->weapon.gadget_id);
			break;
		case ItemType::ITEM_RELIQUARY:
			this->make_scene_reliquary_info_proto(notify.mutable_reliquary(), item);
			break;
		default:
			break;
	}
	this->owning_player->conn->send_packet(&notify);

	this->set_equip_guid_by_slot(excel_item->equip_type, item->guid);
}

void YSAvatar::do_unequip(EquipType equip_type) {
	AvatarEquipChangeNotify notify;
	notify.set_avatarguid(this->avatar_guid);
	notify.set_equiptype(equip_type);
	notify.set_equipguid(0);
	this->owning_player->conn->send_packet(&notify);

	this->set_equip_guid_by_slot(equip_type, 0);
}

const exceloutput::AvatarData *YSAvatar::get_excel() const {
	return &exceloutput::avatar_datas.at(this->avatar_id);
}

void YSAvatar::recalc_talent_ids() {
	this->talent_ids.clear();
	const exceloutput::AvatarSkillDepotData *excel_avatar_skill_depot;
	try {
		excel_avatar_skill_depot = &exceloutput::avatar_skill_depot_datas.at(this->skill_depot_id);
	} catch (const std::out_of_range &) {
		return;
	}
	for (int talent_group : excel_avatar_skill_depot->talent_groups) {
		for (const auto &e : exceloutput::talent_skill_datas) {
			const exceloutput::TalentSkillData *talent_skill = &e.second;
			if (talent_skill->talent_group_id == talent_group) {
				this->talent_ids.push_back(talent_skill->id);
			}
		}
	}
}

void YSPlayer::switch_avatar(int guid) {
	const YSAvatar *prev_avatar = this->get_current_avatar();
	this->team_current_avatar_guid = guid;
	const YSAvatar *new_avatar = this->get_current_avatar();

	 
	SceneEntityDisappearNotify disappearnotify;
	disappearnotify.add_entitylist(prev_avatar->avatar_entity_id);
	disappearnotify.set_disappeartype(VisionType::VISION_REPLACE);
	this->conn->send_packet(&disappearnotify);

	 
	SceneEntityAppearNotify appearnotify;
	new_avatar->make_scene_entity_info_proto(appearnotify.add_entitylist());
	appearnotify.set_param(prev_avatar->avatar_entity_id);  
	appearnotify.set_appeartype(VisionType::VISION_REPLACE);
	this->conn->send_packet(&appearnotify);
}

YSPlayerItem *YSPlayer::add_item(int item_id) {
	 
	int item_guid = get_next_guid();

	YSPlayerItem *item = &this->items[item_guid];
	item->guid = item_guid;
	item->item_id = item_id;
	return item;
}

YSAvatar *YSPlayer::add_avatar(int avatar_id) {
	const exceloutput::AvatarData *excel_avatar = &exceloutput::avatar_datas.at(avatar_id);

	YSPlayerItem *initial_weapon = this->add_item(excel_avatar->initial_weapon_id);

	int avatar_guid = get_next_guid();
	YSAvatar *avatar = &this->avatars[avatar_guid];
	avatar->owning_player = this;
	avatar->avatar_id = avatar_id;
	avatar->avatar_guid = avatar_guid;
	avatar->level = sloppy_cfg.avatar_level;
	avatar->avatar_entity_id = get_next_runtime_entity_id(RuntimeIDCategory::AVATAR_CATE);
	avatar->weapon_guid = initial_weapon->guid;
	avatar->weapon_entity_id = get_next_runtime_entity_id(RuntimeIDCategory::GADGET_CATE);
	avatar->reliquary_bracer_guid = 0;
	avatar->reliquary_dress_guid = 0;
	avatar->reliquary_shoes_guid = 0;
	avatar->reliquary_ring_guid = 0;
	avatar->reliquary_necklace_guid = 0;

	this->equips_ref.insert({ initial_weapon->guid, avatar_guid });
	this->avatars_by_id_ref.insert({ avatar_id, avatar_guid });

	 
	switch (avatar_id) {
		case 10000005: avatar->skill_depot_id = 506; break;  
		case 10000007: avatar->skill_depot_id = 704; break;  
		default: avatar->skill_depot_id = excel_avatar->skill_depot_id; break;
	}

	avatar->recalc_talent_ids();

	if (this->has_sent_avatardatanotify) {
		 
	}

	return avatar;
}

void YSPlayer::remove_avatar(int avatar_guid) {
	 
	 
}

YSRuntimeEntity *YSPlayer::scene_spawn_gadget(int gadget_id) {
	int entity_id = get_next_runtime_entity_id(RuntimeIDCategory::GADGET_CATE);

	YSRuntimeEntity *entity = &this->scene_entities[entity_id];

	entity->runtime_entity_id = entity_id;
	entity->entity_type = ProtEntityType::PROT_ENTITY_GADGET;
	YSRuntimeEntity::Gadget *entity_gadget = &entity->var.emplace<YSRuntimeEntity::Gadget>(YSRuntimeEntity::Gadget());
	entity_gadget->gadget_id = gadget_id;

	return entity;
}

YSRuntimeEntity *YSPlayer::scene_spawn_monster(int monster_id) {
	int entity_id = get_next_runtime_entity_id(RuntimeIDCategory::MONSTER_CATE);

	YSRuntimeEntity *entity = &this->scene_entities[entity_id];
	entity->runtime_entity_id = entity_id;
	entity->entity_type = ProtEntityType::PROT_ENTITY_MONSTER;
	YSRuntimeEntity::Monster *entity_monster = &entity->var.emplace<YSRuntimeEntity::Monster>(YSRuntimeEntity::Monster());
	entity_monster->monster_id = monster_id;

	const exceloutput::MonsterData *excel_monster = entity_monster->get_excel();

	if (excel_monster->equip_1 != 0) {
		entity_monster->weapon_gadget_ids.push_back(excel_monster->equip_1);
	}
	if (excel_monster->equip_2 != 0) {
		entity_monster->weapon_gadget_ids.push_back(excel_monster->equip_2);
	}

	return entity;
}

YSRuntimeEntity *YSPlayer::scene_spawn_npc(int npc_id) {
	int entity_id = get_next_runtime_entity_id(RuntimeIDCategory::NPC_CATE);

	YSRuntimeEntity *entity = &this->scene_entities[entity_id];
	entity->runtime_entity_id = entity_id;
	entity->entity_type = ProtEntityType::PROT_ENTITY_NPC;
	YSRuntimeEntity::Npc *entity_npc = &entity->var.emplace<YSRuntimeEntity::Npc>(YSRuntimeEntity::Npc());
	entity_npc->npc_id = npc_id;

	return entity;
}

void YSPlayer::scene_despawn_entity(int entity_id) {
	YSRuntimeEntity *entity = &this->scene_entities.at(entity_id);
	entity->alive = false;
}


YSPlayer mainplayer;
YSConnection mainconn;

void init_mainplayer() {
	mainplayer.team_entity_id = get_next_runtime_entity_id(RuntimeIDCategory::MANAGER_CATE);
	mainplayer.adventure_rank = sloppy_cfg.adventure_rank;
	mainplayer.mora = sloppy_cfg.mora;
	mainplayer.primogems = sloppy_cfg.primogems;

	if (sloppy_cfg.give_all_avatars) {
		std::vector<int> avatar_ids;
		for (const auto &it : exceloutput::avatar_datas) avatar_ids.push_back(it.first);
		std::sort(avatar_ids.begin(), avatar_ids.end());
		for (int id : avatar_ids) mainplayer.add_avatar(id);
	}

	 
	std::istringstream team(sloppy_cfg.starter_team);
	std::string token;
	std::unordered_set<int> seen;
	while (std::getline(team, token, ',')) {
		size_t consumed = 0;
		int id = std::stoi(token, &consumed);
		if (token.find_first_not_of(" \t", consumed) != std::string::npos || !seen.insert(id).second || mainplayer.team_avatars.size() >= 4 ||
			!exceloutput::avatar_datas.count(id)) throw std::runtime_error("invalid [defaults] team");
		if (!mainplayer.avatars_by_id_ref.count(id)) mainplayer.add_avatar(id);
		mainplayer.team_avatars.push_back(mainplayer.get_avatar_by_avatar_id(id)->avatar_guid);
	}
	if (mainplayer.team_avatars.empty()) throw std::runtime_error("[defaults] team is empty");

	mainplayer.team_current_avatar_guid = mainplayer.team_avatars.at(0);

	 
	for (const auto &it : exceloutput::item_datas) {
		if (!sloppy_cfg.give_all_items) break;
		const exceloutput::ItemData *excel_item = &it.second;
		switch (excel_item->type) {
			case ItemType::ITEM_MATERIAL:
			case ItemType::ITEM_WEAPON:
			case ItemType::ITEM_RELIQUARY:
				mainplayer.add_item(excel_item->id);
				break;
			default:
				break;
		}
	}

	 
	if (!exceloutput::scene_datas.count(sloppy_cfg.start_scene) || !binoutput::scene_points.count(sloppy_cfg.start_scene)) throw std::runtime_error("unknown [defaults] scene");
	mainplayer.current_location.sceneid = sloppy_cfg.start_scene;
	mainplayer.current_location.pos.x = sloppy_cfg.start_x;
	mainplayer.current_location.pos.y = sloppy_cfg.start_y;
	mainplayer.current_location.pos.z = sloppy_cfg.start_z;
	mainplayer.current_location.rot.x = 0.0f;
	mainplayer.current_location.rot.y = sloppy_cfg.start_yaw;
	mainplayer.current_location.rot.z = 0.0f;
	mainplayer.safe_location = mainplayer.return_location = mainplayer.current_location;
}

#include "player_save.inc"
#include "mail_system.inc"

void unlock_missing_avatars() {
	if (!sloppy_cfg.give_all_avatars) return;
	std::vector<int> avatar_ids;
	for (const auto &it : exceloutput::avatar_datas) avatar_ids.push_back(it.first);
	std::sort(avatar_ids.begin(), avatar_ids.end());
	int added = 0;
	for (int id : avatar_ids) {
		if (mainplayer.avatars_by_id_ref.count(id)) continue;
		mainplayer.add_avatar(id);
		++added;
	}
	if (added) sloppy_log("[AVATARS] Unlocked %d missing CBT1 characters (total %zu)", added, mainplayer.avatars.size());
}

 
 
 

void handle_GetPlayerTokenReq(YSConnection *conn, const GetPlayerTokenReq *getplayertokenreq) {
	GetPlayerTokenRsp getplayertokenrsp;
	getplayertokenrsp.set_retcode(Retcode::RET_SUCC);
	getplayertokenrsp.set_uid(sloppy_cfg.player_uid);
	getplayertokenrsp.set_token("token1");
	getplayertokenrsp.set_accounttype(1);
	getplayertokenrsp.set_accountuid(std::to_string(sloppy_cfg.player_uid));
	conn->send_packet(&getplayertokenrsp);
}

void handle_PlayerLoginReq(YSConnection *conn, const PlayerLoginReq *playerloginreq) {
	conn->player->current_scene_load_state = SceneLoadState::LOADING_NEW_SCENE;

	PlayerDataNotify playerdatanotify;
	playerdatanotify.set_nickname(sloppy_cfg.player_nickname);
	playerdatanotify.set_servertime(0);
	conn->player->fill_player_props(playerdatanotify.mutable_propmap());
	conn->send_packet(&playerdatanotify);

	OpenStateUpdateNotify openstateupdatenotify;
	google::protobuf::Map<uint32_t, uint32_t> *openstatemap = openstateupdatenotify.mutable_openstatemap();
	openstatemap->insert({ OpenStateType::OPEN_STATE_PAIMON, 1 });
	openstatemap->insert({ OpenStateType::OPEN_STATE_PAIMON_NAVIGATION, 1 });
	openstatemap->insert({ OpenStateType::OPEN_STATE_AVATAR_PROMOTE, 1 });
	openstatemap->insert({ OpenStateType::OPEN_STATE_AVATAR_TALENT, 1 });
	openstatemap->insert({ OpenStateType::OPEN_STATE_WEAPON_PROMOTE, 1 });
	openstatemap->insert({ OpenStateType::OPEN_STATE_WEAPON_AWAKEN, 1 });
	openstatemap->insert({ OpenStateType::OPEN_STATE_QUEST_REMIND, 1 });
	openstatemap->insert({ OpenStateType::OPEN_STATE_GAME_GUIDE, 1 });
	openstatemap->insert({ OpenStateType::OPEN_STATE_COOK, 1 });
	openstatemap->insert({ OpenStateType::OPEN_STATE_WEAPON_UPGRADE, 1 });
	openstatemap->insert({ OpenStateType::OPEN_STATE_RELIQUARY_UPGRADE, 1 });
	openstatemap->insert({ OpenStateType::OPEN_STATE_RELIQUARY_PROMOTE, 1 });
	openstatemap->insert({ OpenStateType::OPEN_STATE_WEAPON_PROMOTE_GUIDE, 1 });
	openstatemap->insert({ OpenStateType::OPEN_STATE_WEAPON_CHANGE_GUIDE, 1 });
	openstatemap->insert({ OpenStateType::OPEN_STATE_PLAYER_LVUP_GUIDE, 1 });
	openstatemap->insert({ OpenStateType::OPEN_STATE_FRESHMAN_GUIDE, 1 });
	openstatemap->insert({ OpenStateType::OPEN_STATE_SKIP_FRESHMAN_GUIDE, 1 });
	openstatemap->insert({ OpenStateType::OPEN_STATE_GUIDE_MOVE_CAMERA, 1 });
	openstatemap->insert({ OpenStateType::OPEN_STATE_GUIDE_SCALE_CAMERA, 1 });
	openstatemap->insert({ OpenStateType::OPEN_STATE_GUIDE_KEYBOARD, 1 });
	openstatemap->insert({ OpenStateType::OPEN_STATE_GUIDE_MOVE, 1 });
	openstatemap->insert({ OpenStateType::OPEN_STATE_GUIDE_JUMP, 1 });
	openstatemap->insert({ OpenStateType::OPEN_STATE_GUIDE_SPRINT, 1 });
	openstatemap->insert({ OpenStateType::OPEN_STATE_GUIDE_MAP, 1 });
	openstatemap->insert({ OpenStateType::OPEN_STATE_GUIDE_ATTACK, 1 });
	openstatemap->insert({ OpenStateType::OPEN_STATE_GUIDE_FLY, 1 });
	openstatemap->insert({ OpenStateType::OPEN_STATE_GUIDE_TALENT, 1 });
	openstatemap->insert({ OpenStateType::OPEN_STATE_GUIDE_RELIC, 1 });
	openstatemap->insert({ OpenStateType::OPEN_STATE_GUIDE_RELIC_PROM, 1 });
	conn->send_packet(&openstateupdatenotify);

	PlayerStoreNotify playerstorenotify;
	playerstorenotify.set_storetype(StoreType::STORE_PACK);
	playerstorenotify.set_weightlimit(STORE_WEIGHT_LIMIT);
	for (const auto &it : conn->player->items) {
		const YSPlayerItem *player_item = &it.second;
		player_item->make_item_proto(playerstorenotify.add_itemlist());
	}
	conn->send_packet(&playerstorenotify);

	AvatarDataNotify avatardatanotify;

	for (const auto &it : conn->player->avatars) {
		const YSAvatar *player_avatar = &it.second;

		int skill_depot_id = player_avatar->skill_depot_id;
		int weapon_guid = player_avatar->weapon_guid;

		AvatarInfo *avatarinfo = avatardatanotify.add_avatarlist();
		avatarinfo->set_avatarid(player_avatar->avatar_id);
		avatarinfo->set_guid(player_avatar->avatar_guid);
		avatarinfo->set_lifestate(LifeState::LIFE_ALIVE);
		avatarinfo->add_equipguidlist(weapon_guid);
		player_avatar->fill_avatar_props(avatarinfo->mutable_propmap());
		player_avatar->fill_avatar_fight_props(avatarinfo->mutable_fightpropmap());
		avatarinfo->set_skilldepotid(skill_depot_id);

		for (int talent_id : player_avatar->talent_ids) {
			avatarinfo->add_talentidlist(talent_id);
		}
	}

	AvatarTeam *avatarteam = &(*avatardatanotify.mutable_avatarteammap())[PLAYER_TEAM_ID];
	for (int guid : conn->player->team_avatars) {
		avatarteam->add_avatarguidlist(guid);
	}

	avatardatanotify.set_curavatarteamid(PLAYER_TEAM_ID);
	avatardatanotify.set_chooseavatarguid(conn->player->team_current_avatar_guid);
	conn->send_packet(&avatardatanotify);

	conn->player->has_sent_avatardatanotify = true;

	AllSeenMonsterNotify allseenmonsternotify;
	for (const auto it : exceloutput::monster_datas) {
		int monster_id = it.first;
		allseenmonsternotify.add_monsteridlist(monster_id);
	}
	conn->send_packet(&allseenmonsternotify);
	QuestListNotify questnotify;
    native_story::on_login();
	for (const auto &entry : conn->player->quest_states) {
		auto *quest = questnotify.add_questlist();
        native_story::fill_quest(quest,entry.first,entry.second);
	}
	conn->send_packet(&questnotify);

	PlayerEnterSceneNotify playerenterscenenotify;
	conn->player->make_player_enter_scene_notify_proto(&playerenterscenenotify, EnterType::ENTER_SELF, 0);
	conn->send_packet(&playerenterscenenotify);

	load_scene_script_data(conn->player->current_location.sceneid);
	conn->player->loaded_groups.clear();
	conn->player->scene_entities.clear();
	conn->player->changed_position();

	PlayerLoginRsp playerloginrsp;
	playerloginrsp.set_retcode(Retcode::RET_SUCC);
	playerloginrsp.set_targetuid(sloppy_cfg.player_uid);
	playerloginrsp.set_dataversion(sloppy_cfg.common_design_data_version);
	playerloginrsp.set_resversion(sloppy_cfg.common_game_res_version);
	conn->send_packet(&playerloginrsp);
}

void handle_PingReq(YSConnection *conn, const PingReq *pingreq) {
	PingRsp pingrsp;
	pingrsp.set_retcode(Retcode::RET_SUCC);
	pingrsp.set_seq(pingreq->seq());
	pingrsp.set_clienttime(pingreq->clienttime());
	conn->send_packet(&pingrsp);
}

void handle_EnterSceneReadyReq(YSConnection *conn, const EnterSceneReadyReq *enterscenereadyreq) {
	EnterScenePeerNotify enterscenepeernotify;
	enterscenepeernotify.set_destsceneid(conn->player->current_location.sceneid);
	enterscenepeernotify.set_peerid(PLAYER_PEER_ID);
	enterscenepeernotify.set_hostpeerid(PLAYER_PEER_ID);
	conn->send_packet(&enterscenepeernotify);

	EnterSceneReadyRsp enterscenereadyrsp;
	enterscenereadyrsp.set_retcode(Retcode::RET_SUCC);
	conn->send_packet(&enterscenereadyrsp);
}

void handle_GetScenePointReq(YSConnection *conn, const GetScenePointReq *getscenepointreq) {
	 

	const binoutput::ConfigScene *scene = &binoutput::scene_points.at(getscenepointreq->sceneid());

	GetScenePointRsp getscenepointrsp;
	getscenepointrsp.set_retcode(Retcode::RET_SUCC);
	getscenepointrsp.set_sceneid(getscenepointreq->sceneid());
	getscenepointrsp.set_belonguid(getscenepointreq->belonguid());
     
     
    for (const auto &it : scene->points)
        getscenepointrsp.add_unlockedpointlist(it.first);
	for (int i = 0; i < 5; i++) {
		getscenepointrsp.add_unlockarealist(i);
	}
	conn->send_packet(&getscenepointrsp);
}

void handle_GetSceneAreaReq(YSConnection *conn, const GetSceneAreaReq *getsceneareareq) {
	GetSceneAreaRsp getscenearearsp;
	getscenearearsp.set_retcode(Retcode::RET_SUCC);
	getscenearearsp.set_sceneid(getsceneareareq->sceneid());
	for (int i = 0; i < 5; i++) {
		getscenearearsp.add_areaidlist(i);
	}
    if(getsceneareareq->sceneid()==3) {
        CityInfo *city=getscenearearsp.add_cityinfolist();
        city->set_cityid(1);
        city->set_level(conn->player->statue_city_level);
        city->set_crystalnum(conn->player->statue_city_crystals);
    }
    conn->send_packet(&getscenearearsp);
}

void handle_SceneInitFinishReq(YSConnection *conn, const SceneInitFinishReq *sceneinitfinishreq) {
	ScenePlayerInfoNotify sceneplayerinfonotify;
	ScenePlayerInfo *sceneplayerinfo = sceneplayerinfonotify.add_playerinfolist();
	sceneplayerinfo->set_uid(sloppy_cfg.player_uid);
	sceneplayerinfo->set_peerid(PLAYER_PEER_ID);
	sceneplayerinfo->set_name(sloppy_cfg.player_nickname);
	sceneplayerinfo->set_isconnected(true);
	conn->send_packet(&sceneplayerinfonotify);

	PlayerEnterSceneInfoNotify playerentersceneinfonotify;
	playerentersceneinfonotify.set_curavatarentityid(conn->player->get_current_avatar()->avatar_entity_id);
	for (int avatar_guid : conn->player->team_avatars) {
		YSAvatar *player_avatar = &conn->player->avatars.at(avatar_guid);

		AvatarEnterSceneInfo *avatarentersceneinfo = playerentersceneinfonotify.add_avatarenterinfo();
		avatarentersceneinfo->set_avatarguid(avatar_guid);
		avatarentersceneinfo->set_avatarentityid(player_avatar->avatar_entity_id);
		avatarentersceneinfo->mutable_avatarabilityinfo()->set_isinited(false);
		avatarentersceneinfo->set_weaponguid(player_avatar->weapon_guid);
		avatarentersceneinfo->set_weaponentityid(player_avatar->weapon_entity_id);
		avatarentersceneinfo->mutable_weaponabilityinfo()->set_isinited(false);
	}
	playerentersceneinfonotify.mutable_teamenterinfo()->set_teamentityid(conn->player->team_entity_id);
	playerentersceneinfonotify.mutable_teamenterinfo()->mutable_teamabilityinfo()->set_isinited(false);
	conn->send_packet(&playerentersceneinfonotify);

	PlayerGameTimeNotify playergametimenotify;
	playergametimenotify.set_gametime(conn->player->game_time);
	playergametimenotify.set_uid(sloppy_cfg.player_uid);
	conn->send_packet(&playergametimenotify);

	SceneTimeNotify scenetimenotify;
	scenetimenotify.set_sceneid(conn->player->current_location.sceneid);
	scenetimenotify.set_scenetime(conn->player->game_time);
	conn->send_packet(&scenetimenotify);

	HostPlayerNotify hostplayernotify;
	hostplayernotify.set_hostuid(sloppy_cfg.player_uid);
	hostplayernotify.set_hostpeerid(PLAYER_PEER_ID);
	conn->send_packet(&hostplayernotify);

	SceneInitFinishRsp sceneinitfinishrsp;
	sceneinitfinishrsp.set_retcode(Retcode::RET_SUCC);
	conn->send_packet(&sceneinitfinishrsp);
}

void handle_ClientScriptEventNotify(YSConnection *conn, const ClientScriptEventNotify *clientscripteventnotify) {
	 
}

void handle_EnterSceneDoneReq(YSConnection *conn, const EnterSceneDoneReq *enterscenedonereq) {
	SceneEntityAppearNotify avatar_appear;
	conn->player->get_current_avatar()->make_scene_entity_info_proto(avatar_appear.add_entitylist());
	avatar_appear.set_appeartype(VisionType::VISION_MEET);
	conn->send_packet(&avatar_appear);

	ScenePlayerLocationNotify sceneplayerlocationnotify;
	PlayerLocationInfo *playerlocationinfo = sceneplayerlocationnotify.add_playerloclist();
	playerlocationinfo->set_uid(sloppy_cfg.player_uid);
	pb_make_vector(playerlocationinfo->mutable_pos(), &conn->player->current_location.pos);
	pb_make_vector(playerlocationinfo->mutable_rot(), &conn->player->current_location.rot);
	conn->send_packet(&sceneplayerlocationnotify);

	conn->player->current_scene_load_state = SceneLoadState::DONE;
    if(exceloutput::scene_datas.at(conn->player->current_location.sceneid).type==SceneType::SCENE_WORLD)
        native_story::event(10,conn->player->current_location.sceneid,1);
	conn->player->scene_flush_entities();

	EnterSceneDoneRsp enterscenedonersp;
	enterscenedonersp.set_retcode(Retcode::RET_SUCC);
	conn->send_packet(&enterscenedonersp);
}

void handle_PlayerSetPauseReq(YSConnection *conn, const PlayerSetPauseReq *playersetpausereq) {
	PlayerSetPauseRsp playersetpausersp;
	playersetpausersp.set_retcode(Retcode::RET_SUCC);
	conn->send_packet(&playersetpausersp);
}

void handle_SceneEntityMoveReq(YSConnection *conn, const SceneEntityMoveReq *sceneentitymovereq) {
	 
	 
	const Vector *pos = &sceneentitymovereq->motioninfo().pos();
	const auto &rot = sceneentitymovereq->motioninfo().rot();
	for (float v : {pos->x(),pos->y(),pos->z(),rot.x(),rot.y(),rot.z()})
		if (!std::isfinite(v) || std::abs(v) > 10000000) return;
	if (pos->x() == 0.0f && pos->y() == 0.0f && pos->z() == 0.0f) {
		return;
	}

	int avatar_entity_id = conn->player->get_current_avatar()->avatar_entity_id;
	 
	 
	 
	 
	if (conn->player->current_scene_load_state == SceneLoadState::DONE) {
		if (sceneentitymovereq->entityid() == avatar_entity_id) {
			conn->player->current_location.pos = pb_convert_vector(pos);
			conn->player->current_location.rot = pb_convert_vector(&sceneentitymovereq->motioninfo().rot());
			conn->player->current_location.motionstate = sceneentitymovereq->motioninfo().state();
            conn->player->changed_position();
            statue_points::on_reach(conn->player->current_location.sceneid,conn->player->current_location.pos);
        }
	}
}

void handle_SceneTransToPointReq(YSConnection *conn, const SceneTransToPointReq *scenetranstopointreq) {
    auto it=binoutput::scene_points.find(scenetranstopointreq->sceneid());
    if(it==binoutput::scene_points.end() || !it->second.points.count(scenetranstopointreq->pointid())) {
        conn->send_empty_rsp_with_retcode<SceneTransToPointRsp>(Retcode::RET_FAIL);return;
    }
    const binoutput::ConfigScenePoint *point = &it->second.points.at(scenetranstopointreq->pointid());
    const Vec3f arrival=(!point->tranpos.x && !point->tranpos.y && !point->tranpos.z)?point->pos:point->tranpos;
    conn->player->enter_scene(scenetranstopointreq->sceneid(),arrival,point->tranrot);
     
    if(point->point_type=="TOWER")gameplay_runtime::heal_party();

	SceneTransToPointRsp scenetranstopointrsp;
	scenetranstopointrsp.set_retcode(Retcode::RET_SUCC);
	scenetranstopointrsp.set_sceneid(scenetranstopointreq->sceneid());
	scenetranstopointrsp.set_pointid(scenetranstopointreq->pointid());
	conn->send_packet(&scenetranstopointrsp);
}

void handle_PersonalSceneJumpReq(YSConnection *conn, const PersonalSceneJumpReq *personalscenejumpreq) {
	const binoutput::ConfigScene *scene = &binoutput::scene_points.at(conn->player->current_location.sceneid);
	const binoutput::ConfigScenePoint *point = &scene->points.at(personalscenejumpreq->pointid());

	conn->player->enter_scene(point->transceneid, point->tranpos, point->tranrot);

	PersonalSceneJumpRsp personalscenejumprsp;
	personalscenejumprsp.set_retcode(Retcode::RET_SUCC);
	personalscenejumprsp.set_destsceneid(point->transceneid);
	pb_make_vector(personalscenejumprsp.mutable_destpos(), &point->tranpos);
	conn->send_packet(&personalscenejumprsp);
}

void handle_DungeonEntryInfoReq(YSConnection *conn, const DungeonEntryInfoReq *dungeonentryinforeq) {
	DungeonEntryInfoRsp dungeonentryinforsp;
	dungeonentryinforsp.set_retcode(Retcode::RET_SUCC);
	dungeonentryinforsp.set_pointid(dungeonentryinforeq->pointid());

	const binoutput::ConfigScene *scene = &binoutput::scene_points.at(conn->player->current_location.sceneid);
	const binoutput::ConfigScenePoint *point = &scene->points.at(dungeonentryinforeq->pointid());

	for (const int dungeon_id : point->dungeon_ids) {
		const exceloutput::DungeonData *excel_dungeon = &exceloutput::dungeon_datas.at(dungeon_id);

		DungeonEntryInfo *dungeonentryinfo = dungeonentryinforsp.add_dungeonentrylist();
		dungeonentryinfo->set_dungeonid(dungeon_id);
		dungeonentryinfo->set_ispassed(false);
		dungeonentryinfo->set_lefttimes(excel_dungeon->daily_limit);
	}
	conn->send_packet(&dungeonentryinforsp);
}

void handle_PlayerEnterDungeonReq(YSConnection *conn, const PlayerEnterDungeonReq *playerenterdungeonreq) {
	const binoutput::ConfigScene *scene = &binoutput::scene_points.at(conn->player->current_location.sceneid);
	const binoutput::ConfigScenePoint *entry_point = &scene->points.at(playerenterdungeonreq->pointid());
	const binoutput::ConfigScenePoint *exit_point = &scene->points.at(entry_point->dungeon_exit_point_id);
	const exceloutput::DungeonData *dungeon = &exceloutput::dungeon_datas.at(playerenterdungeonreq->dungeonid());

	conn->player->return_location.sceneid = conn->player->current_location.sceneid;
	conn->player->return_location.pos = exit_point->pos;
	conn->player->return_location.rot = exit_point->rot;
	conn->player->enter_scene_spawn(dungeon->scene_id);

	PlayerEnterDungeonRsp playerenterdungeonrsp;
	playerenterdungeonrsp.set_retcode(Retcode::RET_SUCC);
	playerenterdungeonrsp.set_pointid(playerenterdungeonreq->pointid());
	playerenterdungeonrsp.set_dungeonid(playerenterdungeonreq->dungeonid());
	conn->send_packet(&playerenterdungeonrsp);
}

void handle_PlayerQuitDungeonReq(YSConnection *conn, const PlayerQuitDungeonReq *playerquitdungeonreq) {
	conn->player->enter_scene(conn->player->return_location.sceneid, conn->player->return_location.pos, conn->player->return_location.rot);

	PlayerQuitDungeonRsp playerquitdungeonrsp;
	playerquitdungeonrsp.set_retcode(Retcode::RET_SUCC);
	conn->send_packet(&playerquitdungeonrsp);
}

void handle_ChangeAvatarReq(YSConnection *conn, const ChangeAvatarReq *changeavatarreq) {
	if (std::find(conn->player->team_avatars.cbegin(), conn->player->team_avatars.cend(), changeavatarreq->guid()) == conn->player->team_avatars.cend()) {
		conn->send_empty_rsp_with_retcode<ChangeAvatarRsp>(Retcode::RET_AVATAR_NOT_EXIST_IN_TEAM);
		return;
	}

	conn->player->switch_avatar(changeavatarreq->guid());

	ChangeAvatarRsp changeavatarrsp;
	changeavatarrsp.set_retcode(Retcode::RET_SUCC);
	changeavatarrsp.set_curguid(changeavatarreq->guid());
	conn->send_packet(&changeavatarrsp);
}

void handle_GetAllMailReq(YSConnection *conn, const GetAllMailReq *) {
    mail_system::get_all(conn);
}
void handle_GetMailItemReq(YSConnection *conn, const GetMailItemReq *req) {
    mail_system::reward(conn,req);
}
void handle_ReadMailNotify(YSConnection *conn, const ReadMailNotify *req) {
    mail_system::read(conn,req);
}
void handle_DelMailReq(YSConnection *conn, const DelMailReq *req) {
    mail_system::erase(conn,req);
}

void handle_GetShopReq(YSConnection *conn, const GetShopReq *getshopreq) {
	GetShopRsp getshoprsp;
	getshoprsp.set_retcode(Retcode::RET_SUCC);
	getshoprsp.mutable_shop()->set_shoptype(getshopreq->shoptype());

	for (const auto &it : exceloutput::shop_plan_datas) {
		const exceloutput::ShopPlanData *excel_shop_plan = &it.second;

		if (excel_shop_plan->shop_type == getshopreq->shoptype()) {
			const exceloutput::ShopGoodsData *excel_shop_goods = &exceloutput::shop_goods_datas.at(excel_shop_plan->goods_id);

			ShopGoods *goods = getshoprsp.mutable_shop()->add_goodslist();
			goods->set_goodsid(excel_shop_plan->goods_id);
			goods->mutable_goodsitem()->set_itemid(excel_shop_goods->result_item_id);
			goods->mutable_goodsitem()->set_count(excel_shop_goods->result_item_count);
			goods->set_scoin(excel_shop_goods->mora_cost);
			goods->set_hcoin(excel_shop_goods->primogem_cost);
			goods->set_boughtnum(0);
			goods->set_buylimit(excel_shop_goods->max_purchases);
			if (excel_shop_goods->consume_1_item_id != 0) {
				ItemParam *cost = goods->add_costitemlist();
				cost->set_itemid(excel_shop_goods->consume_1_item_id);
				cost->set_count(excel_shop_goods->consume_1_item_count);
			}
			if (excel_shop_goods->consume_2_item_id != 0) {
				ItemParam *cost = goods->add_costitemlist();
				cost->set_itemid(excel_shop_goods->consume_2_item_id);
				cost->set_count(excel_shop_goods->consume_2_item_count);
			}
		}
	}

	conn->send_packet(&getshoprsp);
}

void handle_WearEquipReq(YSConnection *conn, const WearEquipReq *wearequipreq) {
	 
	 
	 
	 
	 

	int target_avatar_guid = wearequipreq->avatarguid();
	int target_equip_guid = wearequipreq->equipguid();

	YSAvatar *target_avatar = &conn->player->avatars.at(target_avatar_guid);
	YSPlayerItem *target_equip = &conn->player->items.at(target_equip_guid);

	const exceloutput::ItemData *excel_target_equip = &exceloutput::item_datas.at(target_equip->item_id);
	EquipType equip_type = excel_target_equip->equip_type;

	YSAvatar *swap_avatar = NULL;
	YSPlayerItem *swap_equip = NULL;
	const auto &it = conn->player->equips_ref.find(target_equip_guid);
	if (it != conn->player->equips_ref.cend()) {
		 
		int swap_avatar_guid = it->second;
		swap_avatar = &conn->player->avatars.at(swap_avatar_guid);
		 
		int swap_equip_guid = target_avatar->get_equip_guid_by_slot(equip_type);
		if (swap_equip_guid != 0) {
			swap_equip = &conn->player->items.at(swap_equip_guid);
		}
	}

	 
	target_avatar->do_equip(target_equip);

	if (swap_avatar != NULL) {
		 
		if (swap_equip == NULL) {
			swap_avatar->do_unequip(equip_type);
		} else {
			swap_avatar->do_equip(swap_equip);
		}
	}

	WearEquipRsp wearequiprsp;
	wearequiprsp.set_retcode(Retcode::RET_SUCC);
	wearequiprsp.set_avatarguid(target_avatar_guid);
	wearequiprsp.set_equipguid(target_equip_guid);
	conn->send_packet(&wearequiprsp);
}

void handle_TakeoffEquipReq(YSConnection *conn, const TakeoffEquipReq *takeoffequipreq) {
	int avatar_guid = takeoffequipreq->avatarguid();
	EquipType equip_type = (EquipType)takeoffequipreq->slot();

	if (equip_type == EquipType::EQUIP_WEAPON) {
		conn->send_empty_rsp_with_retcode<TakeoffEquipRsp>(Retcode::RET_EQUIP_CAN_NOT_WAKE_OFF_WEAPON);
		return;
	}

	YSAvatar *avatar = &conn->player->avatars.at(avatar_guid);
	avatar->do_unequip(equip_type);

	TakeoffEquipRsp takeoffequiprsp;
	takeoffequiprsp.set_retcode(Retcode::RET_SUCC);
	takeoffequiprsp.set_avatarguid(avatar_guid);
	takeoffequiprsp.set_slot(equip_type);
	conn->send_packet(&takeoffequiprsp);
}

void handle_SetUpAvatarTeamReq(YSConnection *conn, const SetUpAvatarTeamReq *setupavatarteamreq) {
	const AvatarTeam *req_avatarteam = &setupavatarteamreq->avatarteam();
	std::unordered_set<uint64_t> seen;
	if (req_avatarteam->avatarguidlist_size() > 4) throw std::runtime_error("team has more than 4 avatars");
	for (uint64_t guid : req_avatarteam->avatarguidlist()) {
		if (guid >= INT32_MAX || !conn->player->avatars.count(static_cast<int>(guid)) || !seen.insert(guid).second)
			throw std::runtime_error("unknown or duplicate team avatar");
	}

	if (req_avatarteam->avatarguidlist().size() == 0) {
		conn->send_empty_rsp_with_retcode<SetUpAvatarTeamRsp>(Retcode::RET_CAN_NOT_REMOVE_CUR_AVATAR_FROM_TEAM);
		return;
	}

	conn->player->team_avatars.clear();
	for (int guid : req_avatarteam->avatarguidlist()) {
		conn->player->team_avatars.push_back(guid);
	}

	AvatarTeamUpdateNotify avatarteamupdatenotify;
	AvatarTeam *avatarteam = &(*avatarteamupdatenotify.mutable_avatarteammap())[PLAYER_TEAM_ID];
	for (int guid : conn->player->team_avatars) {
		avatarteam->add_avatarguidlist(guid);
		YSAvatar *avatar = &conn->player->avatars.at(guid);
		avatarteamupdatenotify.mutable_avatarentityidmap()->insert({ (uint64_t)guid, (uint32_t)avatar->avatar_entity_id });
	}
	conn->send_packet(&avatarteamupdatenotify);

	 
	 
	int prev_field_avatar_guid = conn->player->team_current_avatar_guid;

	if (std::find(conn->player->team_avatars.cbegin(), conn->player->team_avatars.cend(), prev_field_avatar_guid) == conn->player->team_avatars.cend()) {
		 
		conn->player->switch_avatar(conn->player->team_avatars.at(0));
	}

	SetUpAvatarTeamRsp setupavatarteamrsp;
	setupavatarteamrsp.set_retcode(Retcode::RET_SUCC);
	setupavatarteamrsp.set_teamid(PLAYER_TEAM_ID);
	setupavatarteamrsp.mutable_avatarteam()->CopyFrom(*req_avatarteam);
	setupavatarteamrsp.set_curavatarguid(setupavatarteamreq->curavatarguid());
	conn->send_packet(&setupavatarteamrsp);
}

void handle_SceneGetAreaExplorePercentReq(YSConnection *conn, const SceneGetAreaExplorePercentReq *scenegetareaexplorepercentreq) {
	SceneGetAreaExplorePercentRsp scenegetareaexplorepercentrsp;
	scenegetareaexplorepercentrsp.set_retcode(Retcode::RET_SUCC);
	scenegetareaexplorepercentrsp.set_areaid(scenegetareaexplorepercentreq->areaid());
	scenegetareaexplorepercentrsp.set_explorepercent(0.01f);
	conn->send_packet(&scenegetareaexplorepercentrsp);
}

void handle_BuyGoodsReq(YSConnection *conn, const BuyGoodsReq *buygoodsreq) {
	conn->send_empty_rsp_with_retcode<BuyGoodsRsp>(Retcode::RET_GOODS_NOT_EXIST);
}

namespace gameplay_runtime {
 
static int max_stamina() {
    static const auto upgrades=statue_rules::load_levels("resources/exceloutput");
    return std::min(1000000,sloppy_cfg.stamina+statue_rules::bonus(mainplayer.statue_city_level,upgrades));
}
static bool online() {return mainconn.peer && mainconn.player==&mainplayer;}
static void sync_avatar(YSAvatar &a) {
    if(!online())return;
    AvatarFightPropNotify n;
    n.set_avatarguid(a.avatar_guid);
    a.fill_avatar_fight_props(n.mutable_fightpropmap());
    mainconn.send_packet(&n);
    AvatarFightPropUpdateNotify u;
    u.set_avatarguid(a.avatar_guid);
    a.fill_avatar_fight_props(u.mutable_fightpropmap());
    mainconn.send_packet(&u);
    if(a.avatar_entity_id==mainplayer.get_current_avatar()->avatar_entity_id) {
        EntityFightPropUpdateNotify e;
        e.set_entityid(a.avatar_entity_id);
        a.fill_avatar_fight_props(e.mutable_fightpropmap());
        mainconn.send_packet(&e);
    }
}
static void refresh_stamina() {
    if(!online())return;
    PlayerPropNotify n;
    pb_add_prop_pair(n.mutable_propmap(),PropType::PROP_MAX_STAMINA,gameplay_runtime::max_stamina());
    pb_add_prop_pair(n.mutable_propmap(),PropType::PROP_CUR_PERSIST_STAMINA,
                     sloppy_cfg.free_stamina ? gameplay_runtime::max_stamina() : current_stamina);
    pb_add_prop_pair(n.mutable_propmap(),PropType::PROP_CUR_TEMPORARY_STAMINA,
                     sloppy_cfg.free_stamina ? gameplay_runtime::max_stamina() : current_stamina);
    mainconn.send_packet(&n);
}
static void reset_cooldowns(YSAvatar &a, uint32_t skill_id) {
    if(!online() || !sloppy_cfg.free_cooldown || !skill_id)return;
    auto it=exceloutput::avatar_skill_datas.find(static_cast<int>(skill_id));
    if(it==exceloutput::avatar_skill_datas.end())return;
    AvatarSkillInfoNotify n;
    n.set_guid(a.avatar_guid);
    auto &info=(*n.mutable_skillmap())[skill_id];
    info.set_passcdtime(0);
    info.add_fullcdtimelist(0);
    info.set_maxchargecount(std::max(1,it->second.max_charges));
    mainconn.send_packet(&n);
}

static bool heal_party() {
    bool changed=false;
    for(auto &kv:mainplayer.avatars) {
        auto &av=kv.second;
        const float maximum=stats(av).hp;
        if(av.current_hp>=maximum-0.01f && av.current_hp>0)continue;
        const bool dead=av.current_hp<=0;
        av.current_hp=maximum;
        sync_avatar(av);
        if(dead && online()) {
            AvatarLifeStateChangeNotify n;
            n.set_avatarguid(av.avatar_guid);
            n.set_lifestate(1);
            mainconn.send_packet(&n);
        }
        changed=true;
    }
    return changed;
}
static void set_mode(bool god) {
    sloppy_cfg.god_mode=god;
    for(auto &kv:mainplayer.avatars) {
        auto &a=kv.second;
        a.current_hp=stats(a).hp;  
        sync_avatar(a);
    }
}
static void tick() {
    if(!initialized) {
        initialized=true;
        current_stamina=gameplay_runtime::max_stamina();
        last_stamina_regen=std::chrono::steady_clock::now();
    }
    const auto now=std::chrono::steady_clock::now();
    if(sloppy_cfg.free_stamina) {
        if(current_stamina!=gameplay_runtime::max_stamina()){current_stamina=gameplay_runtime::max_stamina();refresh_stamina();}
        last_stamina_regen=now;
    } else if(now-last_stamina_regen>=std::chrono::milliseconds(250)) {
        const auto d=std::chrono::duration_cast<std::chrono::milliseconds>(now-last_stamina_regen).count();
         
        const int gain=stamina_statue_rules::regenerate(current_stamina,gameplay_runtime::max_stamina(),static_cast<int>(std::min<long long>(d,60000)))-current_stamina;
        if(gain>0){current_stamina=std::min(gameplay_runtime::max_stamina(),current_stamina+gain);refresh_stamina();last_stamina_regen=now;}
    }
}
}
void handle_EvtCostStaminaNotify(YSConnection *conn,const EvtCostStaminaNotify *notice) {
    if(!conn || !conn->player || !std::isfinite(notice->coststamina()))return;
    if(sloppy_cfg.free_stamina){gameplay_runtime::current_stamina=gameplay_runtime::max_stamina();gameplay_runtime::refresh_stamina();return;}
    gameplay_runtime::current_stamina=stamina_statue_rules::apply_cost(gameplay_runtime::current_stamina,gameplay_runtime::max_stamina(),notice->coststamina());
    gameplay_runtime::last_stamina_regen=std::chrono::steady_clock::now();
    gameplay_runtime::refresh_stamina();
}
void handle_SceneAvatarStaminaStepReq(YSConnection *conn,const SceneAvatarStaminaStepReq *) {
    SceneAvatarStaminaStepRsp rsp; rsp.set_retcode(Retcode::RET_SUCC);conn->send_packet(&rsp);
    if(sloppy_cfg.free_stamina)gameplay_runtime::refresh_stamina();
}
void handle_EvtDoSkillSuccNotify(YSConnection *conn,const EvtDoSkillSuccNotify *notice) {
    if(!conn||!conn->player||!sloppy_cfg.free_cooldown)return;
    for(auto &kv:conn->player->avatars) {
        if(kv.second.avatar_entity_id==static_cast<int>(notice->casterid())) {
            gameplay_runtime::reset_cooldowns(kv.second,notice->skillid());
            return;
        }
    }
}
namespace gameplay_runtime {
static void command(std::string, std::vector<std::string> a) {
    try {
        if(a.empty()||a[0]=="help") {
            sloppy_log("gameplay status | god <on|off|toggle> | stamina <on|off> | cooldown <on|off> | heal");
            sloppy_log("stamina/cooldown ON = normal costs, OFF = free; god ON = invulnerability + high stats");
            return;
        }
        if(a[0]=="status") {
            sloppy_log("[GAMEPLAY] god=%s stamina=%s cooldown=%s (cooldown reset via CBT1 notify is CLIENT-UNVERIFIED)",
                sloppy_cfg.god_mode?"on":"off",sloppy_cfg.free_stamina?"off":"on",
                sloppy_cfg.free_cooldown?"off":"on");
            sloppy_log("[STAMINA] current=%d max=%d (raw CBT1 units, 100 = 1 stamina)",current_stamina,gameplay_runtime::max_stamina());return;
        }
        if(a[0]=="heal") {
            heal_party();
            sloppy_log("[GAMEPLAY] Party healed to mode-specific maximum HP");return;
        }
        if(a.size()!=2)throw std::runtime_error("expected on/off after god/stamina/cooldown");
        const bool on=a[1]=="on" || a[1]=="true";
        if(!on && a[1]!="off" && a[1]!="false" && !(a[0]=="god"&&a[1]=="toggle"))
            throw std::runtime_error("use on/off");
        if(a[0]=="god") {
            const bool enable=a[1]=="toggle"?!sloppy_cfg.god_mode:on;
            set_mode(enable);sloppy_log("[GAMEPLAY] god %s (client combat still requires testing)",enable?"ON":"OFF");return;
        }
        if(a[0]=="stamina") {
            sloppy_cfg.free_stamina=!on;
            current_stamina=gameplay_runtime::max_stamina();
            last_stamina_regen=std::chrono::steady_clock::now();
            refresh_stamina();
            sloppy_log("[GAMEPLAY] stamina consumption %s",on?"ON":"OFF");return;
        }
        if(a[0]=="cooldown") {
            sloppy_cfg.free_cooldown=!on;
            sloppy_log("[GAMEPLAY] cooldown %s (CBT1 reset notification is experimental; client may enforce its own CD)",on?"ON":"OFF");return;
        }
        throw std::runtime_error("unknown gameplay command");
    } catch(const std::exception &e){command_error(e.what());sloppy_log("[GAMEPLAY] %s",e.what());}
}
}

namespace console_ext { static int integer(const std::string&, int, int); }

 
 
namespace statue_points {
static std::chrono::steady_clock::time_point last_heal{};
static bool valid_point(int scene,int id) {
    const auto it=binoutput::scene_points.find(scene);
    if(it==binoutput::scene_points.end())return false;
    const auto point=it->second.points.find(id);
    return point!=it->second.points.end() && point->second.point_type=="TOWER";
}
bool near_point(int scene,int id,const Vec3f &pos,float radius) {
    if(!valid_point(scene,id))return false;
    const auto &p=binoutput::scene_points.at(scene).points.at(id).pos;
    return stamina_statue_rules::within_radius(pos.x-p.x,pos.y-p.y,pos.z-p.z,radius);
}
static bool heal_if_near(int scene,const Vec3f &pos) {
    if(!gameplay_runtime::online() || mainplayer.current_location.sceneid!=scene ||
       mainplayer.current_scene_load_state!=SceneLoadState::DONE)return false;
    const auto it=binoutput::scene_points.find(scene);
    if(it==binoutput::scene_points.end())return false;
    bool close=false;
    for(const auto &kv:it->second.points) {
        if(kv.second.point_type=="TOWER" && near_point(scene,kv.first,pos,10.0f)) {
            close=true;break;
        }
    }
    if(!close)return false;
    const auto now=std::chrono::steady_clock::now();
    if(now-last_heal<std::chrono::seconds(4))return true;
    last_heal=now;
    if(gameplay_runtime::heal_party())
        sloppy_log("[STATUE] Party healed at CBT1 statue point");
    return true;
}
void on_reach(int scene,const Vec3f &pos) {heal_if_near(scene,pos);}
}  

void handle_LevelupCityReq(YSConnection *conn,const LevelupCityReq *req) {
    if(!conn || !conn->player)return;
    LevelupCityRsp rsp;
    rsp.set_sceneid(req->sceneid());rsp.set_areaid(req->areaid());
    rsp.set_retcode(Retcode::RET_FAIL);
    auto &p=*conn->player;
    try {
         
        bool standing_near=false;
        if(p.current_location.sceneid==3 && p.current_scene_load_state==SceneLoadState::DONE)
            for(const auto &item:binoutput::scene_points.at(3).points)
                if(item.second.point_type=="TOWER" &&
                   statue_points::near_point(3,item.first,p.current_location.pos,12.0f))
                    standing_near=true;
        if(req->sceneid()!=3 || req->areaid()<1 || req->areaid()>4 || !standing_near ||
            req->itemnum()<1 || req->itemnum()>1000) {
            conn->send_packet(&rsp);return;
        }
        static const auto upgrades=statue_rules::load_levels("resources/exceloutput");
        static const auto rewards=statue_rules::load_rewards("resources/exceloutput");
        const int next=p.statue_city_level+1;
        auto next_it=upgrades.find(next);
        if(next_it==upgrades.end() || next_it->second.need<=0) {conn->send_packet(&rsp);return;}
        int item_guid=0;
        for(const auto &item:p.items)
            if(item.second.item_id==107001 && item.second.material.count>=static_cast<int>(req->itemnum())) {
                item_guid=item.first;break;
            }
        if(!item_guid) {conn->send_packet(&rsp);return;}
         
        if(p.statue_city_crystals+static_cast<int>(req->itemnum())>next_it->second.need) {
            conn->send_packet(&rsp);return;
        }
         
        if(p.statue_city_crystals+static_cast<int>(req->itemnum())==next_it->second.need &&
           next_it->second.reward && !rewards.count(next_it->second.reward)) {
            conn->send_packet(&rsp);return;
        }
        const auto old_items=p.items;
        const int old_exp=p.adventure_exp,old_primos=p.primogems;
        const int old_level=p.statue_city_level,old_crystals=p.statue_city_crystals;
        try {
            p.items.at(item_guid).material.count-=req->itemnum();
            p.statue_city_crystals+=req->itemnum();
            const bool leveled=p.statue_city_crystals==next_it->second.need;
            if(leveled) {
                p.statue_city_level=next;
                p.statue_city_crystals=0;
                if(next_it->second.reward)
                    for(const auto &entry:rewards.at(next_it->second.reward)) {
                        if(entry.first==102)p.adventure_exp+=entry.second;
                        else if(entry.first==201)p.primogems+=entry.second;
                        else if(exceloutput::item_datas.count(entry.first)) {
                            auto it=std::find_if(p.items.begin(),p.items.end(),[&](const auto &kv){return kv.second.item_id==entry.first;});
                            if(it==p.items.end()) {
                                auto *item=p.add_item(entry.first);item->material.count=entry.second;
                            } else if(it->second.material.count<=INT32_MAX-entry.second)
                                it->second.material.count+=entry.second;
                            else throw std::runtime_error("statue reward material overflow");
                        } else throw std::runtime_error("unsupported statue reward item");
                    }
            }
            if(!player_save::save())throw std::runtime_error("statue offering save failed");
            rsp.set_retcode(Retcode::RET_SUCC);
            auto *info=rsp.mutable_cityinfo();
            info->set_cityid(1);info->set_level(p.statue_city_level);info->set_crystalnum(p.statue_city_crystals);
            conn->send_packet(&rsp);
            PlayerPropNotify props;p.fill_player_props(props.mutable_propmap());conn->send_packet(&props);
            for(const auto &kv:p.items) {
                auto old=old_items.find(kv.first);
                if(old!=old_items.end() && old->second.material.count==kv.second.material.count)continue;
                StoreItemChangeNotify n;n.set_storetype(StoreType::STORE_PACK);
                kv.second.make_item_proto(n.add_itemlist());conn->send_packet(&n);
            }
            if(leveled) {
                gameplay_runtime::current_stamina=gameplay_runtime::max_stamina();
                gameplay_runtime::refresh_stamina();
            }
            sloppy_log("[STATUE] Offering %u crystals: city level %d, progress %d",req->itemnum(),p.statue_city_level,p.statue_city_crystals);
            return;
        } catch(const std::exception &e) {
            p.items=old_items;
            p.adventure_exp=old_exp;p.primogems=old_primos;
            p.statue_city_level=old_level;p.statue_city_crystals=old_crystals;
            throw;
        }
    }catch(const std::exception &e) {sloppy_log("[STATUE] Level-up failed: %s",e.what());}
    conn->send_packet(&rsp);
}
void handle_UnlockTransPointReq(YSConnection *conn,const UnlockTransPointReq *req) {
    if(!conn || !conn->player)return;
    UnlockTransPointRsp rsp;
    const auto it=binoutput::scene_points.find(static_cast<int>(req->sceneid()));
     
    rsp.set_retcode(it!=binoutput::scene_points.end() &&
        it->second.points.count(static_cast<int>(req->pointid())) ?
        Retcode::RET_SUCC : Retcode::RET_FAIL);
    conn->send_packet(&rsp);
}
void handle_EnterTransPointRegionNotify(YSConnection *conn,const EnterTransPointRegionNotify *req) {
    if(!conn || !conn->player)return;
    const int scene=static_cast<int>(req->sceneid()),point=static_cast<int>(req->pointid());
    if(conn->player->current_location.sceneid==scene &&
       statue_points::near_point(scene,point,conn->player->current_location.pos,10.0f))
        statue_points::on_reach(scene,conn->player->current_location.pos);
}
void handle_GadgetInteractReq(YSConnection *conn, const GadgetInteractReq *req) {
    if(!conn || !conn->player)return;
    GadgetInteractRsp rsp;
    rsp.set_gadgetentityid(req->gadgetentityid());
    rsp.set_gadgetid(req->gadgetid());
    rsp.set_optype(req->optype());
    rsp.set_retcode(Retcode::RET_FAIL);
     
     
     
    if(req->optype()==InterOpType::INTER_OP_FINISH && req->gadgetid()==70110001 &&
       conn->player->current_scene_load_state==SceneLoadState::DONE) {
        const int scene=conn->player->current_location.sceneid;
        const auto it=binoutput::scene_points.find(scene);
        if(it!=binoutput::scene_points.end()) {
            for(const auto &pt:it->second.points) {
                if(pt.second.point_type=="TOWER" &&
                   statue_points::near_point(scene,pt.first,conn->player->current_location.pos,10.0f)) {
                    statue_points::on_reach(scene,conn->player->current_location.pos);
                    rsp.set_retcode(Retcode::RET_SUCC);
                    break;
                }
            }
        }
    }
    auto it=conn->player->scene_entities.find(static_cast<int>(req->gadgetentityid()));
    if(it!=conn->player->scene_entities.end() && it->second.alive &&
       it->second.entity_type==ProtEntityType::PROT_ENTITY_GADGET &&
       it->second.gadget()->gadget_id==static_cast<int>(req->gadgetid())) {
        auto &entity=it->second;
         
         
        if(req->optype()==InterOpType::INTER_OP_FINISH && req->gadgetid()>=70210001 && req->gadgetid()<=70210099 &&
            entity.gadget()->gadget_state!=GadgetState::GADGET_STATE_ChestLocked &&
            entity.gadget()->gadget_state!=GadgetState::GADGET_STATE_ChestOpened) {
            rsp.set_retcode(Retcode::RET_SUCC);
            rsp.set_interacttype(InteractType::INTERACT_OPEN_CHEST);
            entity.gadget()->gadget_state=GadgetState::GADGET_STATE_ChestOpened;
            GadgetStateNotify notify;
            notify.set_gadgetentityid(req->gadgetentityid());
            notify.set_gadgetstate(GadgetState::GADGET_STATE_ChestOpened);
            notify.set_isenableinteract(false);
            conn->send_packet(&notify);
        }
    }
    conn->send_packet(&rsp);
}
void handle_EvtBeingHitNotify(YSConnection *conn,const EvtBeingHitNotify *notice) {
    if(!conn || !conn->player || !notice->has_attackresult())return;
    const auto &hit=notice->attackresult();
    const float damage=hit.damage();
    if(!std::isfinite(damage) || damage<=0 || damage>1000000.0f)return;
    const int target=static_cast<int>(hit.defenseid());
    const int attacker=static_cast<int>(hit.attackerid());
     
     
    YSAvatar *victim=nullptr;
    for(auto &kv:conn->player->avatars)
        if(kv.second.avatar_entity_id==target){victim=&kv.second;break;}
    if(victim) {
        auto enemy=conn->player->scene_entities.find(attacker);
        if(attacker!=0 && (enemy==conn->player->scene_entities.end() || !enemy->second.alive ||
           enemy->second.entity_type!=ProtEntityType::PROT_ENTITY_MONSTER))return;
        const auto maximum=gameplay_runtime::stats(*victim).hp;
        if(victim->current_hp<0)victim->current_hp=maximum;
        const float old=victim->current_hp;
        victim->current_hp=gameplay_rules::apply_damage(old,damage,sloppy_cfg.god_mode);
        gameplay_runtime::sync_avatar(*victim);
        if(old>0 && victim->current_hp<=0) {
            AvatarLifeStateChangeNotify life;
            life.set_avatarguid(victim->avatar_guid);
            life.set_lifestate(2);  
            life.set_sourceentityid(attacker);
            conn->send_packet(&life);
        }
        return;
    }
    auto it=conn->player->scene_entities.find(target);
    if(it==conn->player->scene_entities.end() || !it->second.alive ||
       it->second.entity_type!=ProtEntityType::PROT_ENTITY_MONSTER)return;
    bool owned=false;
    for(const auto &avatar:conn->player->avatars)
        if(avatar.second.avatar_entity_id==attacker){owned=true;break;}
    if(!owned)return;
    auto &entity=it->second;
    entity.current_hp=gameplay_rules::apply_damage(entity.current_hp,damage,false);
    devtools::on_damage(target,damage);
    EntityFightPropUpdateNotify update;
    update.set_entityid(target);
    (*update.mutable_fightpropmap())[FightPropType::FIGHT_PROP_CUR_HP]=entity.current_hp;
    conn->send_packet(&update);
    if(entity.current_hp<=0) {
        native_story::event(1,entity.monster()->monster_id,1);
        native_story::event(3,entity.monster()->monster_id,1);
        conn->player->scene_despawn_entity(target);
        conn->player->scene_flush_entities();
    }
}

void handle_DungeonPlayerDieReq(YSConnection *conn,const DungeonPlayerDieReq *) {
    DungeonPlayerDieRsp rsp;
     
    rsp.set_retcode(Retcode::RET_FAIL);
    conn->send_packet(&rsp);
}
void handle_NpcTalkReq(YSConnection *conn,const NpcTalkReq *req) {
    if(!native_story::handle_talk(conn,req))devtools::handle_talk(conn,req);
}
void handle_AddQuestContentProgressReq(YSConnection *conn,const AddQuestContentProgressReq *req) {native_story::progress_request(conn,req);}
void handle_GetQuestTalkHistoryReq(YSConnection *conn,const GetQuestTalkHistoryReq *req) {native_story::talk_history(conn,req);}
void handle_QuestCreateEntityReq(YSConnection *conn,const QuestCreateEntityReq *req) {native_story::create_entity(conn,req);}
void handle_QuestDestroyEntityReq(YSConnection *conn,const QuestDestroyEntityReq *req) {native_story::destroy_entity(conn,req);}
void handle_LogTalkNotify(YSConnection *conn,const LogTalkNotify *req) {native_story::log_talk(conn,req);}
void handle_CutSceneFinishNotify(YSConnection *conn,const CutSceneFinishNotify *req) {native_story::cutscene_finished(conn,req);}

void handle_ChangeGameTimeReq(YSConnection *conn, const ChangeGameTimeReq *changehametimereq) {
	conn->player->game_time = static_cast<int>(changehametimereq->gametime() % 86400);
	SceneTimeNotify scenetimenotify;
	scenetimenotify.set_sceneid(conn->player->current_location.sceneid);
	scenetimenotify.set_scenetime(conn->player->game_time);
	scenetimenotify.set_ispaused(false);
	conn->send_packet(&scenetimenotify);

	ChangeGameTimeRsp changegametimersp;
	changegametimersp.set_curgametime(conn->player->game_time);
	changegametimersp.set_retcode(Retcode::RET_SUCC);
	conn->send_packet(&changegametimersp);
}


std::atomic_bool queued_shutdown{false};

void sloppy_shutdown() {
	interrupt_dispatch_server();
	queued_shutdown = true;
}

void print_socket_error(const char *str) {
#ifdef _WIN32
	char msg[256];
	FormatMessage(FORMAT_MESSAGE_FROM_SYSTEM | FORMAT_MESSAGE_IGNORE_INSERTS, 0, WSAGetLastError(), 0, msg, 256, 0);
	printf("%s: %s\n", str, msg);
#else
	perror(str);
#endif
}

void game_server_main() {
	 
	 

	enet_initialize();

	ENetAddress addr;
	enet_address_set_host(&addr, sloppy_cfg.game_bind_addr.c_str());
	addr.port = sloppy_cfg.game_bind_port;

	ENetHost *host = enet_host_create(&addr,   sloppy_cfg.game_max_clients,   0,   0,   0);
	if (host == NULL) {
		print_socket_error("enet_create_host");
		exit(1);
	}
	enet_host_compress_with_range_coder(host);
	host->checksum = enet_crc32;

	sloppy_log("game listening on port %d", addr.port);
	auto next_save = std::chrono::steady_clock::now() + std::chrono::seconds(sloppy_cfg.autosave_seconds);

	ENetEvent ev;
	while (!queued_shutdown) {
		std::unique_lock<std::recursive_mutex> state_lock(player_state_mutex);
		int ret = enet_host_service(host, &ev, 20);  
		if (ret < 0) {
			print_socket_error("enet_host_service");
			break;
		}

		 
		YSConnection *conn = &mainconn;
		if (std::chrono::steady_clock::now() >= next_save) {
			player_save::save();
			next_save = std::chrono::steady_clock::now() + std::chrono::seconds(sloppy_cfg.autosave_seconds);
		}
        devtools::tick();
        playback::tick();
        native_story::tick();
        gameplay_runtime::tick();

		switch (ev.type) {
			case ENET_EVENT_TYPE_CONNECT: {
				conn->player = &mainplayer;
				conn->player->conn = conn;
				conn->peer = ev.peer;
				sloppy_log("\x1b[97mEVENT_TYPE_CONNECT\x1b[0m");
				break;
			}
			case ENET_EVENT_TYPE_DISCONNECT: {
				player_save::save();
				if (conn->player) conn->player->conn = nullptr;
				conn->player = NULL;
				conn->peer = NULL;
				sloppy_log("\x1b[97mEVENT_TYPE_DISCONNECT\x1b[0m");
				break;
			}
			case ENET_EVENT_TYPE_RECEIVE: {
				unsigned short cmdid = 0;
				std::unique_ptr<const google::protobuf::Message> decoded(decode_packet(ev.packet, &cmdid));
				enet_packet_destroy(ev.packet);
				const auto *body = decoded.get();
				if (body == NULL) {
					break;
				}
				if (!cmdids::cmd_id_to_detail.at(cmdid)->is_allow_client || !conn->player) break;
                devtools::on_packet("C>S",cmdids::cmd_id_to_detail.at(cmdid)->name,cmdid);

				if (dont_log_cmds.find(cmdid) == dont_log_cmds.end()) {
					const char *cmdname = cmdids::cmd_id_to_detail[cmdid]->name.c_str();
					std::string json_string;
					google::protobuf::util::MessageToJsonString(*body, &json_string);
					sloppy_log(COLOR_CLIENT_TO_SERVER "[client->server] %hu %s %s" COLOR_RESET, cmdid, cmdname, json_string.c_str());
				}

 
#define HANDLE_RSP(req_cmdname, rsp_cmdname) \
					case CMD_ID_##req_cmdname: \
						try { \
							handle_##req_cmdname(conn, reinterpret_cast<const req_cmdname *>(body)); \
						} catch (const std::exception &exc) {\
							sloppy_log("%s", exc.what()); \
							conn->send_empty_rsp_with_retcode<rsp_cmdname>(Retcode::RET_FAIL); \
						} \
						break;

 
#define HANDLE(req_cmdname) \
					case CMD_ID_##req_cmdname: \
						try { \
							handle_##req_cmdname(conn, reinterpret_cast<const req_cmdname *>(body)); \
						} catch (const std::exception &exc) {\
							sloppy_log("%s", exc.what()); \
						} \
						break;

				switch (cmdid) {
					HANDLE(PingReq)
					HANDLE_RSP(GetPlayerTokenReq, GetPlayerTokenRsp)
					HANDLE_RSP(PlayerLoginReq, PlayerLoginRsp)
					HANDLE_RSP(EnterSceneReadyReq, EnterSceneReadyRsp)
					HANDLE_RSP(GetScenePointReq, GetScenePointRsp)
					HANDLE_RSP(GetSceneAreaReq, GetSceneAreaRsp)
					HANDLE_RSP(SceneInitFinishReq, SceneInitFinishRsp)
					HANDLE_RSP(EnterSceneDoneReq, EnterSceneDoneRsp)
					HANDLE_RSP(PlayerSetPauseReq, PlayerSetPauseRsp)
					HANDLE_RSP(SceneTransToPointReq, SceneTransToPointRsp)
					HANDLE(SceneEntityMoveReq)
                    HANDLE(EvtBeingHitNotify)
                    HANDLE_RSP(LevelupCityReq,LevelupCityRsp)
                    HANDLE_RSP(UnlockTransPointReq,UnlockTransPointRsp)
                    HANDLE(EnterTransPointRegionNotify)
                    HANDLE_RSP(GadgetInteractReq,GadgetInteractRsp)
                    HANDLE(EvtCostStaminaNotify)
                    HANDLE_RSP(SceneAvatarStaminaStepReq,SceneAvatarStaminaStepRsp)
                    HANDLE(EvtDoSkillSuccNotify)
                    HANDLE_RSP(NpcTalkReq,NpcTalkRsp)
                    HANDLE_RSP(AddQuestContentProgressReq,AddQuestContentProgressRsp)
                    HANDLE_RSP(GetQuestTalkHistoryReq,GetQuestTalkHistoryRsp)
                    HANDLE_RSP(QuestCreateEntityReq,QuestCreateEntityRsp)
                    HANDLE_RSP(QuestDestroyEntityReq,QuestDestroyEntityRsp)
                    HANDLE(LogTalkNotify)
                    HANDLE(CutSceneFinishNotify)
					HANDLE_RSP(ChangeAvatarReq, ChangeAvatarRsp)
					HANDLE_RSP(GetAllMailReq, GetAllMailRsp)
                    HANDLE_RSP(GetMailItemReq, GetMailItemRsp)
                    HANDLE(ReadMailNotify)
                    HANDLE_RSP(DelMailReq, DelMailRsp)
					HANDLE_RSP(GetShopReq, GetShopRsp)
					HANDLE_RSP(WearEquipReq, WearEquipRsp)
					HANDLE_RSP(TakeoffEquipReq, TakeoffEquipRsp)
					HANDLE_RSP(SetUpAvatarTeamReq, SetUpAvatarTeamRsp)
					HANDLE_RSP(SceneGetAreaExplorePercentReq, SceneGetAreaExplorePercentRsp)
					HANDLE_RSP(BuyGoodsReq, BuyGoodsRsp)
					HANDLE(ClientScriptEventNotify)
					HANDLE_RSP(ChangeGameTimeReq, ChangeGameTimeRsp)
					HANDLE_RSP(PersonalSceneJumpReq, PersonalSceneJumpRsp)
					HANDLE_RSP(DungeonEntryInfoReq, DungeonEntryInfoRsp)
					HANDLE_RSP(PlayerEnterDungeonReq, PlayerEnterDungeonRsp)
					HANDLE_RSP(PlayerQuitDungeonReq, PlayerQuitDungeonRsp)
					HANDLE_RSP(DungeonPlayerDieReq, DungeonPlayerDieRsp)
				}
#undef HANDLE

				break;
			}
			default:
				break;
		}
		 
		state_lock.unlock();
		std::this_thread::sleep_for(std::chrono::milliseconds(1));
	}

	player_save::save();
	enet_host_destroy(host);
	enet_deinitialize();
}

typedef void (*sloppy_rlcmd_proc_with_target)(YSConnection *target, std::string label, std::vector<std::string> args);
typedef void (*sloppy_rlcmd_proc_no_target)(std::string label, std::vector<std::string> args);

struct RlCmdProcDesc {
	bool need_target;
	union {
		sloppy_rlcmd_proc_with_target proc_with_target;
		sloppy_rlcmd_proc_no_target proc_no_target;
	};
};
std::unordered_map<std::string, RlCmdProcDesc> rlcmd_map;

std::vector<std::string> string_split(std::string str, char sep = ' ') {
	std::vector<std::string> parts;
	std::istringstream iss(str);
	std::string token;
	while (std::getline(iss, token, sep)) {
		parts.emplace_back(token);
	}
	return parts;
}

template <typename U>
struct NumRel {
	U value;
	bool relative;
	inline U resolve(U base) {
		if (this->relative) {
			return base + this->value;
		} else {
			return this->value;
		}
	}
};

template <typename T>
struct Parse {
	static void parse_one(std::string arg, T *out);
};
template <> void Parse<int>::parse_one(std::string arg, int *out) { *out = std::stoi(arg); }
template <> void Parse<float>::parse_one(std::string arg, float *out) { *out = std::stof(arg); }
template <> void Parse<std::string>::parse_one(std::string arg, std::string *out) { *out = arg; }

template <typename U>
struct Parse<std::optional<U>> {
	static void parse_one(std::string arg, std::optional<U> *out) {
		if (!arg.empty()) {
			U value;
			Parse<U>::parse_one(arg, &value);
			*out = std::optional<U>(value);
		}
	}
};

template <typename U>
struct Parse<NumRel<U>> {
	static void parse_one(std::string arg, NumRel<U> *out) {
		out->relative = (arg[0] == '~');
		if (out->relative) {
			if (arg.size() == 1) {
				out->value = U();
			} else {
				Parse<U>::parse_one(arg.substr(1), &out->value);
			}
		} else {
			Parse<U>::parse_one(arg, &out->value);
		}
	}
};

template <typename... Args>
void parse_args(std::vector<std::string> args_in, Args *...args_out) {
	while (args_in.size() < sizeof...(args_out)) {
		args_in.emplace_back();
	}
	int i = 0;
	([&]{
		Parse<Args>::parse_one(args_in[i++], args_out);
	}(), ...);
}

void cmd_warp(YSConnection *target, std::string label, std::vector<std::string> args) {
	if (args.size() < 3) {
		command_error("usage: warp <x> <y> <z> [sceneid]");
		sloppy_log("usage: %s <x> <y> <z> [<sceneid>]", label.c_str());
		return;
	}
	NumRel<float> x;
	NumRel<float> y;
	NumRel<float> z;
	std::optional<int> sceneid_opt;

	try {
		parse_args(args, &x, &y, &z, &sceneid_opt);
	} catch (std::exception &) {
		command_error("failed to parse arguments");
		sloppy_log("%s: failed to parse arguments", label.c_str());
		return;
	}

	int sceneid;
	if (sceneid_opt.has_value()) {
		sceneid = sceneid_opt.value();
		try {
			exceloutput::scene_datas.at(sceneid);
		} catch (std::out_of_range &) {
			command_error("unknown scene");
			sloppy_log("%s: no such scene %d", label.c_str(), sceneid);
			return;
		}
	} else {
		sceneid = target->player->current_location.sceneid;
	}

	Vec3f pos;
	pos.x = x.resolve(target->player->current_location.pos.x);
	pos.y = y.resolve(target->player->current_location.pos.y);
	pos.z = z.resolve(target->player->current_location.pos.z);
	target->player->enter_scene(sceneid, pos, Vec3f());
}

 
void cmd_scene(YSConnection *target, std::string label, std::vector<std::string> args) {
	if (args.size() < 1) {
		command_error("usage: scene <sceneid>");
		sloppy_log("usage: %s <sceneid>", label.c_str());
		return;
	}

	int sceneid;
	try {
		parse_args(args, &sceneid);
	} catch (std::exception &) {
		command_error("failed to parse arguments");
		sloppy_log("%s: failed to parse arguments", label.c_str());
		return;
	}

	try {
		exceloutput::scene_datas.at(sceneid);
	} catch (std::out_of_range &) {
		command_error("unknown scene");
		sloppy_log("%s: no such scene %d", label.c_str(), sceneid);
		return;
	}

	target->player->enter_scene_spawn(sceneid);
}

namespace console_ext { static void help(); }
void cmd_help(std::string, std::vector<std::string>) {
    sloppy_log("Sloppy Lite commands:");
    sloppy_log("  pos                - show position");
    sloppy_log("  scene <id>         - change scene");
    sloppy_log("  warp <x> <y> <z> [scene] - teleport");
    sloppy_log("  npc <id> [count]   - spawn NPC near player");
    sloppy_log("  spawn npc|monster|gadget <id> [count]");
    sloppy_log("  spawn list|clear|remove <entity_id>");
    sloppy_log("  gameplay status|god on|off|stamina on|off|cooldown on|off|heal");
    sloppy_log("  save               - save profile");
    sloppy_log("  stop               - exit (terminal only)");
}

void cmd_stop(std::string label, std::vector<std::string> args) {
	sloppy_shutdown();
}

void cmd_elfie(YSConnection *target, std::string label, std::vector<std::string> args) {
	SceneEntityAppearNotify appear;
	appear.set_appeartype(VisionType::VISION_MEET);

	SceneEntityInfo *entityinfo = appear.add_entitylist();
	entityinfo->set_entitytype(ProtEntityType::PROT_ENTITY_NPC);
	entityinfo->set_entityid(get_next_runtime_entity_id(RuntimeIDCategory::NPC_CATE));
	pb_make_vector(entityinfo->mutable_motioninfo()->mutable_pos(), &target->player->current_location.pos);
	entityinfo->mutable_motioninfo()->mutable_rot();
	entityinfo->mutable_motioninfo()->mutable_speed();
	entityinfo->set_lifestate(LifeState::LIFE_ALIVE);
	entityinfo->mutable_abilityinfo()->set_isinited(false);
	SceneNpcInfo *npcinfo = entityinfo->mutable_npc();
	npcinfo->set_npcid(1469);  

	target->send_packet(&appear);

	sloppy_log("elfie :)");
}

void cmd_switchelement(YSConnection *target, std::string label, std::vector<std::string> args) {
	if (args.size() < 1) {
		sloppy_log("usage: se <element>");
		command_error("usage: se <element>");
		return;
	}

	YSAvatar *avatar = target->player->get_current_avatar();

	int depot_base;
	switch (avatar->avatar_id) {
		case 10000005: depot_base = 500; break;
		case 10000007: depot_base = 700; break;
		default:
			sloppy_log("se: active avatar must be lumine or aether");
			command_error("active avatar must be lumine or aether");
			return;
	}

	std::string *element_name = &args[0];

	int depot_offset;
	if (!element_name->compare("anemo")) {
		depot_offset = 4;
	} else if (!element_name->compare("geo")) {
		depot_offset = 6;
	} else if (!element_name->compare("none")) {
		depot_offset = 1;
	} else {
		sloppy_log("se: invalid element \"%s\"", element_name->c_str());
		command_error("invalid element");
		return;
	}

	avatar->skill_depot_id = depot_base + depot_offset;
	avatar->recalc_talent_ids();

	AvatarSkillDepotChangeNotify avatarskilldepotchangenotify;
	avatarskilldepotchangenotify.set_skilldepotid(avatar->skill_depot_id);
	avatarskilldepotchangenotify.set_avatarguid(avatar->avatar_guid);
	avatarskilldepotchangenotify.set_entityid(avatar->avatar_entity_id);
	for (int talent_id : avatar->talent_ids) {
		avatarskilldepotchangenotify.add_talentidlist(talent_id);
	}
	target->send_packet(&avatarskilldepotchangenotify);
}

void cmd_pos(YSConnection *target, std::string label, std::vector<std::string> args) {
	const char *state;
	switch (target->player->current_scene_load_state) {
		case SceneLoadState::DONE: state = "done";
		case SceneLoadState::LOADING_NEW_SCENE: state = "loading new scene";
		case SceneLoadState::LOADING_SAME_SCENE: state = "loading same scene";
	}
	sloppy_log("sceneid=%d (%s)", target->player->current_location.sceneid, state);
	sloppy_log("pos x=%.3f y=%.3f z=%.3f", target->player->current_location.pos.x, target->player->current_location.pos.y, target->player->current_location.pos.z);
	sloppy_log("rot x=%.3f y=%.3f z=%.3f", target->player->current_location.rot.x, target->player->current_location.rot.y, target->player->current_location.rot.z);
}

 

 
 
 
 
 

 
 
 
 

void run_cmd(YSConnection *target, std::string label, std::string args_line = std::string()) {
	auto it = rlcmd_map.find(label);
	if (it != rlcmd_map.end()) {
		RlCmdProcDesc *rlcmd = &it->second;
		if (rlcmd->need_target) {
			if (target == NULL) {
				command_error("command requires a connected player");
				sloppy_log("command \"%s\" requires a target", label.c_str());
			} else {
				rlcmd->proc_with_target(target, label, string_split(args_line));
			}
		} else {
			rlcmd->proc_no_target(label, string_split(args_line));
		}
	} else {
		command_error("unknown command: " + label);
		sloppy_log("no such command \"%s\"", label.c_str());
	}
}

void rlcmd_add_with_target(std::string label, sloppy_rlcmd_proc_with_target proc) {
	RlCmdProcDesc *desc = &rlcmd_map[label];
	desc->need_target = true;
	desc->proc_with_target = proc;
}
void rlcmd_add_no_target(std::string label, sloppy_rlcmd_proc_no_target proc) {
	RlCmdProcDesc *desc = &rlcmd_map[label];
	desc->need_target = false;
	desc->proc_no_target = proc;
}
void mail_system::register_commands() { rlcmd_add_no_target("mail", mail_system::dispatch); }


void execute_repl_line(std::string line) {
	std::lock_guard<std::recursive_mutex> state_lock(player_state_mutex);
	if (line.empty()) return;
	if (line[0] == '#') {
		return;
	}

	 
	 
	YSConnection *conn = mainconn.peer == NULL ? NULL : &mainconn;

	size_t first_word_begin_idx = line.find_first_not_of(" /!.");
	if (first_word_begin_idx == std::string::npos) {
		return;
	}
	size_t first_word_end_idx = line.find(' ', first_word_begin_idx);
	if (first_word_end_idx == std::string::npos) {
		std::string cmdname = line.substr(first_word_begin_idx);
		
		run_cmd(conn, cmdname);
		return;
	}
	std::string cmdname = line.substr(first_word_begin_idx, first_word_end_idx - first_word_begin_idx);
	
	size_t second_word_begin_idx = line.find_first_not_of(" ", first_word_end_idx);
	if (second_word_begin_idx == std::string::npos) {
		run_cmd(conn, cmdname);
		return;
	}
	std::string argline = line.substr(second_word_begin_idx);
	run_cmd(conn, cmdname, argline);
}

void execute_repl_line(std::string line);
#include "console_ext.inc"
#include "devtools.inc"
#include "playback.inc"
#include "native_story.inc"

void interactive_main() {
	 


#ifndef _WIN32
	const char *term = std::getenv("TERM");
	if (!term || std::string(term) == "dumb" || std::string(term) == "cons25" || std::string(term) == "emacs") {
		 
		while (!queued_shutdown && !stop_requested) {
			sloppy_log("sloppy >");
			pollfd input{STDIN_FILENO, POLLIN, 0};
			while (!queued_shutdown && !stop_requested) {
				int result = poll(&input, 1, 100);
				if (result < 0 && errno != EINTR) { stop_requested = 1; break; }
				if (result <= 0) continue;
				std::string line;
				if (!std::getline(std::cin, line)) stop_requested = 1;
				else execute_repl_line(line);
				break;
			}
		}
		return;
	}
#endif
    sloppy_rx.set_completion_callback([](const std::string &line,int &context_len)->replxx::Replxx::completions_t {
        static const std::vector<std::string> commands={"help","pos","scene","warp","npc","spawn","gameplay","save","stop"};
        replxx::Replxx::completions_t out;
        context_len=static_cast<int>(line.size());
        if(line.find(' ')!=std::string::npos)return out;
        for(const auto &cmd:commands) if(cmd.compare(0,line.size(),line)==0)out.emplace_back(cmd);
        return out;
    });
	sloppy_rx.bind_key(replxx::Replxx::KEY::control('C'), [](char32_t key) {
		stop_requested = 1;
		return sloppy_rx.invoke(replxx::Replxx::ACTION::ABORT_LINE, key);
	});

	sloppy_rx.install_window_change_handler();

	std::atomic_bool reading{true};
	std::thread interrupt([&] {
		while (reading && !stop_requested) std::this_thread::sleep_for(std::chrono::milliseconds(50));
		if (reading && stop_requested) {
			sloppy_rx.emulate_key_press(replxx::Replxx::KEY::control('U'));
			sloppy_rx.emulate_key_press(replxx::Replxx::KEY::control('K'));
			sloppy_rx.emulate_key_press(replxx::Replxx::KEY::control('D'));
		}
	});

	{
		std::ifstream historyf(HISTORY_FILE_NAME);
		sloppy_rx.history_load(historyf);
	}

	while (!queued_shutdown && !stop_requested) {
		const char *line;
		do {
			line = sloppy_rx.input("\x1b[90msloppy > \x1b[0m");
		} while (line == NULL && errno == EAGAIN && !stop_requested);
		if (line != NULL) {
			if (line[0] != '\0') {
				sloppy_rx.history_add(line);
				execute_repl_line(std::string(line));
			}
		} else {
			printf("EOF\n");
			sloppy_shutdown();
		}
	}
	reading = false;
	interrupt.join();

	sloppy_rx.history_sync(HISTORY_FILE_NAME);
}

 
void register_all_commands() {
    rlcmd_add_no_target("help",cmd_help);
    rlcmd_add_no_target("stop",cmd_stop);
    rlcmd_add_no_target("save",[](std::string,std::vector<std::string>){
        if(player_save::save())sloppy_log("Profile saved");
    });
    rlcmd_add_with_target("pos",cmd_pos);
    rlcmd_add_with_target("warp",cmd_warp);
    rlcmd_add_with_target("scene",cmd_scene);
    rlcmd_add_no_target("spawn",console_ext::dispatch);
    rlcmd_add_no_target("npc",[](std::string,std::vector<std::string> a){
        a.insert(a.begin(),"npc");console_ext::dispatch("spawn",a);
    });
    rlcmd_add_no_target("gameplay",gameplay_runtime::command);
}

 
static bool terminal_stream(FILE *file) {
#ifdef _WIN32
    return _isatty(_fileno(file)) != 0;
#else
    return isatty(fileno(file)) != 0;
#endif
}

void non_interactive_main() {
    if (!terminal_stream(stdin)) {
        auto process_line=[](const std::string &line) {
            try { execute_repl_line(line); }
            catch (const std::exception &e) { sloppy_log("[ERROR] %s", e.what()); }
        };
#ifndef _WIN32
         
         
        std::string line;bool discard=false;
        while (!stop_requested && !queued_shutdown) {
            pollfd input{STDIN_FILENO,POLLIN,0};
            int ready=::poll(&input,1,100);
            if(ready<0) {if(errno==EINTR)continue;break;}
            if(!ready)continue;
            char buffer[4096];auto count=::read(STDIN_FILENO,buffer,sizeof(buffer));
            if(count<=0) {if(count<0&&errno==EINTR)continue;break;}
            for(ssize_t i=0;i<count&&!stop_requested&&!queued_shutdown;++i) {
                if(buffer[i]=='\n') {if(!discard)process_line(line);line.clear();discard=false;}
                else if(!discard) {
                    if(line.size()>=65536) {line.clear();discard=true;sloppy_log("[ERROR] console line exceeds 64 KiB");}
                    else line.push_back(buffer[i]);
                }
            }
        }
#else
        HANDLE input=GetStdHandle(STD_INPUT_HANDLE);
         
         
        HANDLE reader=CreateThread(nullptr,0,[](LPVOID handle)->DWORD {
            std::string line;bool discard=false;
            while(!stop_requested&&!queued_shutdown) {
                char buffer[4096];DWORD count=0;
                if(!ReadFile(static_cast<HANDLE>(handle),buffer,sizeof(buffer),&count,nullptr)||!count)break;
                for(DWORD i=0;i<count&&!stop_requested&&!queued_shutdown;++i) {
                    if(buffer[i]=='\n') {
                        if(!discard) {
                            try {execute_repl_line(line);}catch(const std::exception &e) {sloppy_log("[ERROR] %s",e.what());}
                        }
                        line.clear();discard=false;
                    } else if(!discard) {
                        if(line.size()>=65536) {line.clear();discard=true;sloppy_log("[ERROR] console line exceeds 64 KiB");}
                        else line.push_back(buffer[i]);
                    }
                }
            }
            return 0;
        },input,0,nullptr);
        if(!reader)throw std::runtime_error("cannot create Windows console reader");
        while(!stop_requested&&!queued_shutdown)Sleep(50);
        CancelSynchronousIo(reader);
         
         
        WaitForSingleObject(reader,1000);CloseHandle(reader);
#endif
    }
    while (!stop_requested && !queued_shutdown) std::this_thread::sleep_for(std::chrono::milliseconds(50));
}

int main(int argc, char *argv[]) {
#ifdef _WIN32
     
    SetConsoleOutputCP(CP_UTF8);
    SetConsoleCP(CP_UTF8);
#endif
	puts("█ Sloppy is free software: you can redistribute it and/or modify it under the terms of");
	puts("█   the GNU Affero General Public License as published by the Free Software Foundation,");
	puts("█   either version 3 of the License, or (at your option) any later version.");
	puts("█ Based on Soggy: https://github.com/LDAsuku/soggy");

	const char *config_file = std::filesystem::exists("sloppy.cfg") ? "sloppy.cfg" : "soggy.cfg";
	int cfg_status = sloppy_load_config_file(config_file);
	if (cfg_status != 0) {
		sloppy_log("error: invalid or missing sloppy.cfg (ini_parse returned %d)", cfg_status);
		return 1;
	}
	if (sloppy_cfg.player_uid <= 0 || sloppy_cfg.player_nickname.empty()) {
		sloppy_log("error: player.uid must be positive and player.nickname must not be empty");
		return 1;
	}
	sloppy_log("player configuration: UID %d, nickname %s", sloppy_cfg.player_uid, sloppy_cfg.player_nickname.c_str());

	if (load_game_data()) {
		sloppy_log("error loading resources");
		return 1;
	}
	if (sloppy_cfg.player_profile_avatar_id != 0) {
		auto it = exceloutput::avatar_datas.find(sloppy_cfg.player_profile_avatar_id);
		if (it == exceloutput::avatar_datas.end() || it->second.profile_icon.empty()) {
			sloppy_log("error: [player] profile_avatar_id is not a valid CBT1 avatar icon ID");
			return 1;
		}
		sloppy_log("profile icon preference: avatar %d (%s); CBT1 client rendering is not controlled by this setting",
			sloppy_cfg.player_profile_avatar_id, it->second.profile_icon.c_str());
	}

	try {
		if(durable_store::Store(sloppy_cfg.save_directory).recover()) sloppy_log("[SAVE] Recovered committed file transaction");
		player_save::load();
		unlock_missing_avatars();
		if (!player_save::save()) return 1;
	} catch (const std::exception &e) {
		sloppy_log("[SAVE] Startup stopped: %s", e.what());
		return 1;
	}
	signal(SIGINT, [](int) { stop_requested = 1; });
	signal(SIGTERM, [](int) { stop_requested = 1; });

    register_all_commands();
	std::thread game_server(&game_server_main);
	std::thread dispatch_server(&dispatch_server_main);

	if (terminal_stream(stdout)) {
		interactive_main();
	} else {
		non_interactive_main();
	}

	sloppy_shutdown();
	game_server.join();
	dispatch_server.join();

	printf("exit\n");

	return 0;
}
