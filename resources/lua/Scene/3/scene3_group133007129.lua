 
 
 
 
 

 
monsters = {
}

 
npcs = {
}

 
gadgets = {
	{ config_id = 443, gadget_id = 70710002, pos = { x = 2831.1, y = 223.2, z = 290.1 }, rot = { x = 0.0, y = 108.6, z = 0.0 }, level = 1, route_id = 3007091, save_route = true },
	{ config_id = 604, gadget_id = 70900042, pos = { x = 2829.1, y = 207.5, z = 324.1 }, rot = { x = 0.0, y = 259.3, z = 0.0 }, level = 1 },
	{ config_id = 625, gadget_id = 70210031, pos = { x = 2828.9, y = 207.9, z = 326.3 }, rot = { x = 0.0, y = 115.8, z = 0.0 }, level = 1, chest_drop_id = 403225, showcutscene = true, isOneoff = true, persistent = true }
}

 
regions = {
	{ config_id = 70, shape = RegionShape.SPHERE, radius = 5, pos = { x = 2830.9, y = 223.7, z = 290.0 } },
	{ config_id = 111, shape = RegionShape.SPHERE, radius = 5, pos = { x = 2825.1, y = 209.6, z = 305.6 } },
	{ config_id = 160, shape = RegionShape.SPHERE, radius = 3, pos = { x = 2828.6, y = 208.3, z = 324.4 } }
}

 
triggers = {
	{ name = "ENTER_REGION_70", event = EventType.EVENT_ENTER_REGION, source = "", condition = "condition_EVENT_ENTER_REGION_70", action = "action_EVENT_ENTER_REGION_70", tlog_tag = "风龙_129_移动精灵3_开始" },
	{ name = "ENTER_REGION_111", event = EventType.EVENT_ENTER_REGION, source = "", condition = "condition_EVENT_ENTER_REGION_111", action = "action_EVENT_ENTER_REGION_111" },
	{ name = "PLATFORM_REACH_POINT_160", event = EventType.EVENT_PLATFORM_REACH_POINT, source = "", condition = "condition_EVENT_PLATFORM_REACH_POINT_160", action = "action_EVENT_PLATFORM_REACH_POINT_160", tlog_tag = "风龙_129_移动精灵3_成功" }
}

 
variables = {
	{ name = "spirit", value = 0, persistent = false }
}

 
 
 
 
 

 
init_config = {
	suite = 1,
	rand_suite = false,
	npcs = { }
}

 
 
 
 
 

suites = {
	{
		 
		 
		monsters = { },
		gadgets = { 443, 604 },
		regions = { 70, 111, 160 },
		triggers = { "ENTER_REGION_70", "ENTER_REGION_111", "PLATFORM_REACH_POINT_160" },
		rand_weight = 100
	}
}

 
 
 
 
 

 
function condition_EVENT_ENTER_REGION_70(context, evt)
	if evt.param1 ~= 70 then return false end
	
	 
	if ScriptLib.GetRegionEntityCount(context, { region_eid = evt.source_eid, entity_type = EntityType.AVATAR }) < 1 then
		return false
	end
	
	 
	if ScriptLib.GetGroupVariableValue(context, "spirit") ~= 0 then
			return false
	end
	
	return true
end

 
function action_EVENT_ENTER_REGION_70(context, evt)
	 
	if 0 ~= ScriptLib.SetPlatformRouteId(context, 443, 3007095) then
	  return -1
	end
	
	 
	if 0 ~= ScriptLib.SetGroupVariableValue(context, "spirit", 1) then
	  return -1
	end
	
	return 0
end

 
function condition_EVENT_ENTER_REGION_111(context, evt)
	if evt.param1 ~= 111 then return false end
	
	 
	if ScriptLib.GetRegionEntityCount(context, { region_eid = evt.source_eid, entity_type = EntityType.AVATAR }) < 1 then
		return false
	end
	
	 
	if ScriptLib.GetGroupVariableValue(context, "spirit") ~= 1 then
			return false
	end
	
	return true
end

 
function action_EVENT_ENTER_REGION_111(context, evt)
	 
	if 0 ~= ScriptLib.SetPlatformRouteId(context, 443, 3007084) then
	  return -1
	end
	
	 
	if 0 ~= ScriptLib.SetGroupVariableValue(context, "spirit", 2) then
	  return -1
	end
	
	return 0
end

 
function condition_EVENT_PLATFORM_REACH_POINT_160(context, evt)
	 
	
	if 443 ~= evt.param1 then
	  return false
	end
	
	if 3007084 ~= evt.param2 then
	  return false
	end
	
	if 3 ~= evt.param3 then
	  return false
	end
	
	
	 
	if ScriptLib.GetGroupVariableValue(context, "spirit") ~= 2 then
			return false
	end
	
	return true
end

 
function action_EVENT_PLATFORM_REACH_POINT_160(context, evt)
	 
	if 0 ~= ScriptLib.CreateGadget(context, { config_id = 625 }) then
	  return -1
	end
	
	return 0
end
