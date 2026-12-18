 
 
 
 
 

 
monsters = {
	{ config_id = 1146, monster_id = 20011201, pos = { x = 1652.7, y = 247.9, z = -1331.9 }, rot = { x = 0.0, y = 0.0, z = 0.0 }, level = 8, drop_id = 303042 },
	{ config_id = 1147, monster_id = 20011201, pos = { x = 1653.3, y = 247.2, z = -1338.3 }, rot = { x = 0.0, y = 0.0, z = 0.0 }, level = 8, drop_id = 303042 },
	{ config_id = 1148, monster_id = 20011201, pos = { x = 1649.7, y = 247.7, z = -1341.5 }, rot = { x = 0.0, y = 0.0, z = 0.0 }, level = 8, drop_id = 303042 },
	{ config_id = 1149, monster_id = 20011201, pos = { x = 1651.2, y = 247.5, z = -1338.8 }, rot = { x = 0.0, y = 0.0, z = 0.0 }, level = 8, drop_id = 303042 },
	{ config_id = 1150, monster_id = 20011201, pos = { x = 1653.1, y = 247.5, z = -1335.2 }, rot = { x = 0.0, y = 0.0, z = 0.0 }, level = 8, drop_id = 303042 },
	{ config_id = 1151, monster_id = 20011201, pos = { x = 1649.8, y = 247.9, z = -1336.4 }, rot = { x = 0.0, y = 0.0, z = 0.0 }, level = 8, drop_id = 303042 }
}

 
npcs = {
}

 
gadgets = {
}

 
regions = {
	{ config_id = 373, shape = RegionShape.SPHERE, radius = 5, pos = { x = 1652.2, y = 247.2, z = -1339.5 } },
	{ config_id = 374, shape = RegionShape.SPHERE, radius = 5, pos = { x = 1660.7, y = 245.7, z = -1338.9 } },
	{ config_id = 375, shape = RegionShape.SPHERE, radius = 60, pos = { x = 1653.0, y = 247.2, z = -1338.8 } }
}

 
triggers = {
	{ name = "CLIENT_EXECUTE_373", event = EventType.EVENT_CLIENT_EXECUTE, source = "ElementFlora", condition = "", action = "action_EVENT_CLIENT_EXECUTE_373", trigger_count = 0 },
	{ name = "QUEST_FINISH_374", event = EventType.EVENT_QUEST_FINISH, source = "", condition = "condition_EVENT_QUEST_FINISH_374", action = "action_EVENT_QUEST_FINISH_374" },
	{ name = "ENTER_REGION_375", event = EventType.EVENT_ENTER_REGION, source = "", condition = "condition_EVENT_ENTER_REGION_375", action = "action_EVENT_ENTER_REGION_375" }
}

 
variables = {
	{ name = "allow_spawn", value = 0, persistent = true }
}

 
 
 
 
 

 
init_config = {
	suite = 2,
	rand_suite = false,
	npcs = { }
}

 
 
 
 
 

suites = {
	{
		 
		 
		monsters = { 1146, 1147, 1148, 1149, 1150, 1151 },
		gadgets = { },
		regions = { 373 },
		triggers = { "CLIENT_EXECUTE_373" },
		rand_weight = 100
	},
	{
		 
		 
		monsters = { },
		gadgets = { },
		regions = { 374, 375 },
		triggers = { "QUEST_FINISH_374", "ENTER_REGION_375" },
		rand_weight = 100
	}
}

 
 
 
 
 

 

 
function action_EVENT_CLIENT_EXECUTE_373(context, evt)
	 
	local this_gadget = ScriptLib.GetGadgetConfigId(context, { gadget_eid = evt.source_eid })
		 
	
	 ScriptLib.SetGadgetEnableInteract(context, 133001247, this_gadget, true)
	
	return 0
end

 
function condition_EVENT_QUEST_FINISH_374(context, evt)
	 
	 
	
	 
	if 30803 ~= evt.param1 then
		return false
	end
	
	 
	if 1 ~= evt.param2 then
		return false
	end
	
	return true
end

 
function action_EVENT_QUEST_FINISH_374(context, evt)
	 
	if 0 ~= ScriptLib.SetGroupVariableValue(context, "allow_spawn", 1) then
	  return -1
	end
	
	return 0
end

 
function condition_EVENT_ENTER_REGION_375(context, evt)
	if evt.param1 ~= 375 then return false end
	
	 
	if ScriptLib.GetRegionEntityCount(context, { region_eid = evt.source_eid, entity_type = EntityType.AVATAR }) < 1 then
		return false
	end
	
	 
	if ScriptLib.GetGroupVariableValue(context, "allow_spawn") ~= 1 then
			return false
	end
	
	return true
end

 
function action_EVENT_ENTER_REGION_375(context, evt)
		 
		if 0 ~= ScriptLib.RefreshGroup(context, { group_id = 133001263, suite = 1 }) then
			return -1
		end
	
	return 0
end
