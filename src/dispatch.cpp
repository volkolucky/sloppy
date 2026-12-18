 

 
 

#include "dispatch.hpp"

 
#include <chrono>
#include <cstddef>
#include <cstdint>
#include <ctime>
#include <fstream>
#include <iterator>
#include <string>

 
#include <httplib.h>

 
#define RAPIDJSON_HAS_STDSTRING 1
#include <rapidjson/stringbuffer.h>
#include <rapidjson/writer.h>

 
#include "log.hpp"
#include "configfile.hpp"
#include "binpack.hpp"

void do_query_region_list(const httplib::Request &req, httplib::Response &rsp) {
	rapidjson::StringBuffer buffer;
	rapidjson::Writer<rapidjson::StringBuffer> writer(buffer);

	writer.StartObject();
	writer.Key("retcode"); writer.Int(0);
	writer.Key("clientCustomConfig"); writer.String("{\"sdkenv\":\"2\",\"visitor\":false,\"devicelist\":null}");
	 
	 
	 

	writer.Key("regionList");
	writer.StartArray();

	writer.StartObject();
	writer.Key("dispatchUrl"); writer.String(sloppy_cfg.dispatch_route_url + "/query_cur_region");
	writer.Key("name"); writer.String("region0");
	writer.Key("title"); writer.String(sloppy_cfg.dispatch_region_title);
	writer.Key("type"); writer.String("DEV_PUBLIC");
	writer.EndObject();

	writer.EndArray();
	writer.EndObject();

	rsp.set_content(buffer.GetString(), "application/json");
}

void do_common_login(const httplib::Request &req, httplib::Response &rsp) {
	rapidjson::StringBuffer buffer;
	rapidjson::Writer<rapidjson::StringBuffer> writer(buffer);

	writer.StartObject();
	writer.Key("retcode"); writer.Int(0);
	writer.Key("data");
	writer.StartObject();
	writer.Key("uid"); writer.String(std::to_string(sloppy_cfg.player_uid));
	writer.Key("token"); writer.String("token1");
	writer.Key("email"); writer.String("sloppy:)");
	writer.EndObject();
	writer.EndObject();

	rsp.set_content(buffer.GetString(), "application/json");
}

extern void lookup_account_by_name(std::string name);
extern void lookup_account_uid_and_token(int uid, std::string token);

void do_sdk_login(const httplib::Request &req, httplib::Response &rsp) {
	 
	do_common_login(req, rsp);
}
void do_sdk_token_login(const httplib::Request &req, httplib::Response &rsp) {
	 
	do_common_login(req, rsp);
}

void do_query_cur_region(const httplib::Request &req, httplib::Response &rsp) {
	rapidjson::StringBuffer buffer;
	rapidjson::Writer<rapidjson::StringBuffer> writer(buffer);

	writer.StartObject();
	writer.Key("retcode"); writer.Int(0);
	writer.Key("regionInfo");
	writer.StartObject();
	writer.Key("gateserverIp"); writer.String(sloppy_cfg.dispatch_game_addr);
	writer.Key("gateserverPort"); writer.Int(sloppy_cfg.dispatch_game_port);
	writer.Key("resourceUrl"); writer.String(sloppy_cfg.dispatch_route_url + "/game_res");
	writer.Key("dataUrl"); writer.String(sloppy_cfg.dispatch_route_url + "/design_data");
	writer.Key("feedbackUrl"); writer.String(sloppy_cfg.dispatch_feedback_url);
	writer.Key("bulletinUrl"); writer.String(sloppy_cfg.dispatch_notices_url);
	writer.Key("handbookUrl"); writer.String(sloppy_cfg.dispatch_guide_url);
	writer.Key("resVersion"); writer.Int(sloppy_cfg.common_game_res_version);
	writer.Key("dataVersion"); writer.Int(sloppy_cfg.common_design_data_version);
	writer.Key("clientCustomConfig"); writer.String("{}");
	writer.Key("regionCustomConfig"); writer.String("{}");
	writer.EndObject();
	writer.EndObject();

	rsp.set_content(buffer.GetString(), "application/json");
}

 

httplib::Server server;

bool dispatch_queued_shutdown = false;

void http_static_handler(const httplib::Request &req, httplib::Response &rsp, const std::string &key) {
	try {
		const Entry *entry = binpack_get_file(key);
		rsp.set_content((char *)entry->data, entry->len, server.find_content_type(key));
	} catch (std::out_of_range &) {
		rsp.status = 404;
	}
}

void dispatch_server_main() {
	httplib::Headers default_headers;
	default_headers.insert({ "Server", "SloppyLite/1.0" });
	server.set_default_headers(default_headers);

     

	server.Get("/static/(.*)", [](const httplib::Request &req, httplib::Response &rsp) {
		http_static_handler(req, rsp, req.matches[1].str());
	});

	server.Get("/query_region_list", do_query_region_list);
	server.Get("/sdk/login", do_sdk_login);
	server.Post("/sdk/login", do_sdk_login);
	server.Get("/sdk/token_login", do_sdk_token_login);
	server.Post("/sdk/token_login", do_sdk_token_login);
	server.Get("/query_cur_region", do_query_cur_region);

	server.Get("/game_res/cur_version.txt", [](const httplib::Request &req, httplib::Response &rsp) {
		rsp.set_content(std::to_string(sloppy_cfg.common_game_res_version), "text/plain");
	});

	server.Get("/game_res/.*", [](const httplib::Request &req, httplib::Response &rsp) {});

	server.Get("/design_data/cur_version.txt", [](const httplib::Request &req, httplib::Response &rsp) {
		rsp.set_content(std::to_string(sloppy_cfg.common_design_data_version), "text/plain");
	});

	server.set_logger([](const httplib::Request &req, const httplib::Response &rsp) {
		 
		sloppy_log("dispatch: %s %s -> HTTP %d", req.method.c_str(), req.path.c_str(), rsp.status);
	});

	server.Get("/", [](const httplib::Request &req, httplib::Response &rsp) {
		http_static_handler(req, rsp, "sloppy_cat.png");
	});

	sloppy_log("dispatch listening on port %d", sloppy_cfg.dispatch_bind_port);

	if (!server.listen(sloppy_cfg.dispatch_bind_addr, sloppy_cfg.dispatch_bind_port) && !dispatch_queued_shutdown) {
		sloppy_log("dispatch could not listen on %s:%d; check if another server is using this port",
			sloppy_cfg.dispatch_bind_addr.c_str(), sloppy_cfg.dispatch_bind_port);
	}

	server.stop();
}

void interrupt_dispatch_server() {
	server.stop();
	dispatch_queued_shutdown = true;
}
