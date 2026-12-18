 
 
 
 
 

 
monsters = {
	{ config_id = 1103, monster_id = 20010901, pos = { x = 2109.0, y = 228.9, z = -1444.0 }, rot = { x = 0.0, y = 291.7, z = 0.0 }, level = 5, drop_id = 303141 }
}

 
npcs = {
}

 
gadgets = {
	{ config_id = 3450, gadget_id = 70220010, pos = { x = 2107.3, y = 229.1, z = -1443.4 }, rot = { x = 0.0, y = 292.8, z = 0.0 }, level = 1 }
}

 
regions = {
	{ config_id = 282, shape = RegionShape.SPHERE, radius = 5, pos = { x = 2107.4, y = 229.2, z = -1443.7 } },
	{ config_id = 283, shape = RegionShape.SPHERE, radius = 5, pos = { x = 2107.4, y = 229.0, z = -1443.2 } },
	{ config_id = 411, shape = RegionShape.SPHERE, radius = 5, pos = { x = 2108.5, y = 228.9, z = -1443.1 } },
	{ config_id = 412, shape = RegionShape.SPHERE, radius = 5, pos = { x = 2099.0, y = 228.0, z = -1437.0 } }
}

 
triggers = {
	{ name = "ENTER_REGION_282", event = EventType.EVENT_ENTER_REGION, source = "", condition = "condition_EVENT_ENTER_REGION_282", action = "action_EVENT_ENTER_REGION_282" },
	{ name = "ENTER_REGION_283", event = EventType.EVENT_ENTER_REGION, source = "", condition = "condition_EVENT_ENTER_REGION_283", action = "" },
	{ name = "CLIENT_EXECUTE_411", event = EventType.EVENT_CLIENT_EXECUTE, source = "ChestStateChange", condition = "", action = "action_EVENT_CLIENT_EXECUTE_411", trigger_count = 0 },
	{ name = "ANY_MONSTER_DIE_412", event = EventType.EVENT_ANY_MONSTER_DIE, source = "", condition = "condition_EVENT_ANY_MONSTER_DIE_412", action = "action_EVENT_ANY_MONSTER_DIE_412" }
}

 
variables = {
	{ name = "dead", value = 1, persistent = false }
}

 
 
 
 
 

 
init_config = {
	suite = 1,
	rand_suite = false,
	npcs = { }
}

 
 
 
 
 

suites = {
	{
		 
		 
		monsters = { },
		gadgets = { 3450 },
		regions = { 282, 283, 411, 412 },
		triggers = { "ENTER_REGION_282", "ENTER_REGION_283", "CLIENT_EXECUTE_411", "ANY_MONSTER_DIE_412" },
		rand_weight = 100
	},
	{
		 
		 
		monsters = { },
		gadgets = { },
		regions = { },
		triggers = { },
		rand_weight = 100
	}
}

 
 
 
 
 

 
function condition_EVENT_ENTER_REGION_282(context, evt)
	if evt.param1 ~= 282 then return false end
	
	 
	if ScriptLib.GetGroupVariableValue(context, "dead") ~= 1 then
			return false
	end
	
	 
	if ScriptLib.GetRegionEntityCount(context, { region_eid = evt.source_eid, entity_type = EntityType.AVATAR }) < 1 then
		return false
	end
	
	return true
end

 
function action_EVENT_ENTER_REGION_282(context, evt)
	 
	if 0 ~= ScriptLib.CreateMonster(context, { config_id = 1103, delay_time = 1 }) then
	  return -1
	end
	
	 
	if 0 ~= ScriptLib.SetGroupVariableValue(context, "dead", 0) then
	  return -1
	end
	
	return 0
end

 
function condition_EVENT_ENTER_REGION_283(context, evt)
	if evt.param1 ~= 283 then return false end
	
	 
	if ScriptLib.GetRegionEntityCount(context, { region_eid = evt.source_eid, entity_type = EntityType.AVATAR }) < 1 then
		return false
	end
	
	return true
end

 

 

 
function action_EVENT_CLIENT_EXECUTE_411(context, evt)
	if evt.param1 == 0 then
		local this_chest = ScriptLib.GetGadgetConfigId(context, { gadget_eid = evt.source_eid })
		local this_group = ScriptLib.GetContextGroupId(context)
		ScriptLib.SetGroupGadgetStateByConfigId(context, this_group, this_chest, GadgetState.Default)
		return 0
	end
end

 
function condition_EVENT_ANY_MONSTER_DIE_412(context, evt)
	 
	if ScriptLib.GetGroupMonsterCount(context) ~= 0 then
		return false
	end
	
	 
	if ScriptLib.GetGroupVariableValue(context, "dead") ~= 0 then
			return false
	end
	
	return true
end

 
function action_EVENT_ANY_MONSTER_DIE_412(context, evt)
		 
		if 0 ~= ScriptLib.RefreshGroup(context, { group_id = 133003447, suite = 2 }) then
			return -1
		end
	
	return 0
end
