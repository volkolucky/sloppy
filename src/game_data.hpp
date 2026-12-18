 

#pragma once

 

#include <map>
#include <string>
#include <unordered_map>
#include <vector>

#include "game_enums.hpp"
#include "vec.hpp"

extern bool load_game_data();

extern bool load_scene_script_data(int sceneid);

namespace exceloutput {

struct AvatarData {
	int id;  
	float base_hp=600.0f, base_attack=20.0f, base_defense=35.0f;
	int hp_curve=22, attack_curve=32, defense_curve=22;
	std::string profile_icon;
	int skill_depot_id;  
	std::vector<int> candidate_skill_depot_ids;  
	int initial_weapon_id;  
	WeaponType weapon_type;  
	AvatarUseType use_type;  
};

struct AvatarSkillDepotData {
	int id;  
	int leader_talent;  
	std::vector<int> talent_groups;  
};

struct AvatarSkillData {
	int id;  
	ElementType energy_type;  
	int energy_cost;  
	int max_charges;  
};

struct ItemData {
	int id;  
	ItemType type;  
	EquipType equip_type;  
	struct {} material;
	struct {
		int gadget_id;  
		WeaponType weapon_type;  
	} weapon;
	struct {} reliquary;
};

struct ShopPlanData {
	int id;  
	int shop_type;  
	int goods_id;  
};

struct ShopGoodsData {
	int id;  
	int result_item_id;  
	int result_item_count;  
	int mora_cost;  
	int primogem_cost;  
	int consume_1_item_id;  
	int consume_1_item_count;  
	int consume_2_item_id;  
	int consume_2_item_count;  
	int max_purchases;  
};

struct TalentSkillData {
	int id;  
	int talent_group_id;  
	int rank;  
};

struct GadgetData {
	int id;  
	int default_camp;  
	bool is_interactive;  
	EntityType entity_type;  
};

struct MonsterData {
	int id;  
	int equip_1;  
	int equip_2;  
};

struct NpcData {
	int id;  
};

struct SceneData {
	int id;  
	SceneType type;  
};

struct DungeonData {
	int id;  
	int scene_id;  
	int daily_limit;  
};

extern std::unordered_map<int, AvatarData> avatar_datas;
extern std::unordered_map<int, std::unordered_map<int,float>> avatar_curve_multipliers;
extern std::unordered_map<int, AvatarSkillDepotData> avatar_skill_depot_datas;
extern std::unordered_map<int, AvatarSkillData> avatar_skill_datas;
extern std::unordered_map<int, ItemData> item_datas;  
extern std::unordered_map<int, ShopPlanData> shop_plan_datas;
extern std::unordered_map<int, ShopGoodsData> shop_goods_datas;
extern std::unordered_map<int, TalentSkillData> talent_skill_datas;
extern std::unordered_map<int, GadgetData> gadget_datas;
extern std::unordered_map<int, MonsterData> monster_datas;
extern std::unordered_map<int, NpcData> npc_datas;
extern std::unordered_map<int, SceneData> scene_datas;
extern std::unordered_map<int, DungeonData> dungeon_datas;

extern std::unordered_map<std::string, std::string> text_map;

}

namespace binoutput {

struct ConfigScenePoint {
	std::string $type;
	std::string point_type;  
	Vec3f pos;
	Vec3f rot;
	Vec3f tranpos;
	Vec3f tranrot;
	int transceneid = 0;  
	std::vector<int> dungeon_ids;
	int dungeon_entry_point_id = 0;  
	int dungeon_exit_point_id = 0;  
};

struct ConfigScene {
	std::unordered_map<int, ConfigScenePoint> points;
};

extern std::unordered_map<int, ConfigScene> scene_points;

}

namespace luares {

 

struct SceneEntity {
	int config_id = 0;
	Vec3f pos;
	Vec3f rot;
	struct {
		int level = 0;
		int gadget_id = 0;
		int route_id = 0;
		bool save_route = false;
		bool persistent = false;
		GadgetState state = GadgetState::GADGET_STATE_Default;
		int chest_drop_id = 0;  
		bool is_one_off = false;
		GadgetType type = GadgetType::GADGET_NONE;
		int point_type = 0;  
		int owner = 0;  
	} gadget;
	struct {
		int level = 0;
		int monster_id = 0;
		bool disable_wander = false;
		int drop_id = 0;
	} monster;
	struct {
		int npc_id = 0;
		int point_id = 0;
	} npc;
};

 
 
 
 
 

struct SceneGroup {
	int id;
	Vec3f pos;
	int area = 0;
	int refresh_time = 0;
	bool refresh_with_block = true;
	std::vector<SceneEntity> gadgets;
	std::vector<SceneEntity> monsters;
	std::vector<SceneEntity> npcs;
	 
};

struct SceneBlock {
	int id;
	Vec2f min;
	Vec2f max;
	std::unordered_map<int, SceneGroup> groups;
};

struct SceneConfig {
	Vec3f born_pos;
	Vec3f born_rot;
	float die_y;
	std::unordered_map<int, SceneBlock> blocks;
};

extern std::unordered_map<int, SceneConfig> scene_configs;

};
