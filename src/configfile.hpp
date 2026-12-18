 
#include <string>

struct SloppyCfg {
	 
	int common_game_res_version = 138541;
	int common_design_data_version = 138541;

	 
	std::string dispatch_bind_addr;
	int dispatch_bind_port = 0;
	std::string dispatch_route_url;
	std::string dispatch_game_addr;
	int dispatch_game_port = 0;
	std::string dispatch_region_title;
	std::string dispatch_feedback_url;
	std::string dispatch_notices_url;
	std::string dispatch_guide_url;

	 
	int player_uid = 91965;
	int player_profile_avatar_id = 0;
	std::string player_nickname = "volkoluck";
	int start_scene = 3;
	float start_x = 2136.926f, start_y = 208.13f, start_z = -1172.234f, start_yaw = 157.219f;
	std::string starter_team = "10000007,10000003,10000006";
	bool give_all_avatars = true, give_all_items = true;
	int avatar_level = 1, adventure_rank = 20, mora = 1, primogems = 1, stamina = 15000;
	 
    float hp = 123456.0f, attack = 123456.0f, defense = 123456.0f;
    bool god_mode = false, free_cooldown = false, free_stamina = false;
	bool saves_enabled = true;
	int autosave_seconds = 30;
	std::string save_directory = "data";

	 
	std::string game_bind_addr;
	int game_bind_port = 0;
	int game_max_clients = 0;
};

extern SloppyCfg sloppy_cfg;

extern int sloppy_load_config_file(const char *filename);
