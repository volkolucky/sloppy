#include "configfile.hpp"
#include "stamina_statue_rules.hpp"

 
#include <string_view>
#include <cmath>
#include <stdexcept>

 
#include <ini.h>

SloppyCfg sloppy_cfg;

static bool boolean(std::string_view value) {
	if (value == "yes" || value == "true" || value == "1") return true;
	if (value == "no" || value == "false" || value == "0") return false;
	throw std::runtime_error("boolean must be yes/no or true/false");
}

static int load(void *user, const char *section, const char *name, const char *value) {
	std::string_view section_sv(section);
	std::string_view name_sv(name);
	if (section_sv == "common") {
		if (name_sv == "game_res_version") {
			sloppy_cfg.common_game_res_version = std::stoi(value);
		} else if (name_sv == "design_data_version") {
			sloppy_cfg.common_design_data_version = std::stoi(value);
		}
	} else if (section_sv == "dispatch") {
		if (name_sv == "bind_addr") {
			sloppy_cfg.dispatch_bind_addr.assign(value);
		} else if (name_sv == "bind_port") {
			sloppy_cfg.dispatch_bind_port = std::stoi(value);
		} else if (name_sv == "route_url") {
			sloppy_cfg.dispatch_route_url.assign(value);
		} else if (name_sv == "game_addr") {
			sloppy_cfg.dispatch_game_addr.assign(value);
		} else if (name_sv == "game_port") {
			sloppy_cfg.dispatch_game_port = std::stoi(value);
		} else if (name_sv == "region_title") {
			sloppy_cfg.dispatch_region_title.assign(value);
		} else if (name_sv == "feedback_url") {
			sloppy_cfg.dispatch_feedback_url.assign(value);
		} else if (name_sv == "notices_url") {
			sloppy_cfg.dispatch_notices_url.assign(value);
		} else if (name_sv == "guide_url") {
			sloppy_cfg.dispatch_guide_url.assign(value);
		}
	} else if (section_sv == "player") {
		if (name_sv == "uid") {
			sloppy_cfg.player_uid = std::stoi(value);
		} else if (name_sv == "nickname") {
			sloppy_cfg.player_nickname.assign(value);
		} else if (name_sv == "profile_avatar_id") {
			sloppy_cfg.player_profile_avatar_id = std::stoi(value);
		}
	} else if (section_sv == "defaults") {
		if (name_sv == "scene") sloppy_cfg.start_scene = std::stoi(value);
		else if (name_sv == "x") sloppy_cfg.start_x = std::stof(value);
		else if (name_sv == "y") sloppy_cfg.start_y = std::stof(value);
		else if (name_sv == "z") sloppy_cfg.start_z = std::stof(value);
		else if (name_sv == "yaw") sloppy_cfg.start_yaw = std::stof(value);
		else if (name_sv == "team") sloppy_cfg.starter_team = value;
		else if (name_sv == "give_all_avatars") sloppy_cfg.give_all_avatars = boolean(value);
		else if (name_sv == "give_all_items") sloppy_cfg.give_all_items = boolean(value);
		else if (name_sv == "avatar_level") sloppy_cfg.avatar_level = std::stoi(value);
		else if (name_sv == "adventure_rank") sloppy_cfg.adventure_rank = std::stoi(value);
		else if (name_sv == "mora") sloppy_cfg.mora = std::stoi(value);
		else if (name_sv == "primogems") sloppy_cfg.primogems = std::stoi(value);
	} else if (section_sv == "stats") {
		if (name_sv == "hp") sloppy_cfg.hp = std::stof(value);
		else if (name_sv == "attack") sloppy_cfg.attack = std::stof(value);
		else if (name_sv == "defense") sloppy_cfg.defense = std::stof(value);
		else if (name_sv == "stamina") sloppy_cfg.stamina = std::stoi(value);
	} else if (section_sv == "gameplay") {
        if(name_sv == "mode") {
            std::string_view mode(value);
            if(mode=="normal")sloppy_cfg.god_mode=false;
            else if(mode=="god")sloppy_cfg.god_mode=true;
            else throw std::runtime_error("gameplay.mode must be normal or god");
        } else if(name_sv == "free_stamina")sloppy_cfg.free_stamina=boolean(value);
        else if(name_sv == "free_cooldown")sloppy_cfg.free_cooldown=boolean(value);
    } else if (section_sv == "saves") {
		if (name_sv == "enabled") sloppy_cfg.saves_enabled = boolean(value);
		else if (name_sv == "autosave_seconds") sloppy_cfg.autosave_seconds = std::stoi(value);
		else if (name_sv == "directory") sloppy_cfg.save_directory = value;
	} else if (section_sv == "game") {
		if (name_sv == "bind_addr") {
			sloppy_cfg.game_bind_addr.assign(value);
		} else if (name_sv == "bind_port") {
			sloppy_cfg.game_bind_port = std::stoi(value);
		} else if (name_sv == "max_clients") {
			sloppy_cfg.game_max_clients = std::stoi(value);
		}
	}
	return 1;
}

int sloppy_load_config_file(const char *filename) {
	try {
		int status = ini_parse(filename, load, nullptr);
		if (status) return status;
        sloppy_cfg.stamina=stamina_statue_rules::normalized_capacity(sloppy_cfg.stamina);
		if (sloppy_cfg.player_profile_avatar_id < 0 || sloppy_cfg.avatar_level < 1 || sloppy_cfg.avatar_level > 90 || sloppy_cfg.adventure_rank < 1 || sloppy_cfg.adventure_rank > 999 ||
			sloppy_cfg.mora < 0 || sloppy_cfg.primogems < 0 || sloppy_cfg.stamina < 1 || sloppy_cfg.autosave_seconds < 1 || sloppy_cfg.autosave_seconds > 3600 ||
			sloppy_cfg.save_directory.empty() || !std::isfinite(sloppy_cfg.hp) || sloppy_cfg.hp <= 0 || !std::isfinite(sloppy_cfg.attack) || sloppy_cfg.attack <= 0 ||
			!std::isfinite(sloppy_cfg.defense) || sloppy_cfg.defense <= 0 || !std::isfinite(sloppy_cfg.start_x) || !std::isfinite(sloppy_cfg.start_y) ||
			!std::isfinite(sloppy_cfg.start_z) || !std::isfinite(sloppy_cfg.start_yaw) || sloppy_cfg.game_max_clients != 1) return -3;
		return 0;
	} catch (const std::exception &) { return -3; }
}
