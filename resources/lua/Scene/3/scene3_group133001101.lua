 
 
 
 
 

 
monsters = {
	{ config_id = 799, monster_id = 20010801, pos = { x = 1844.0, y = 194.7, z = -1381.8 }, rot = { x = 0.0, y = 0.0, z = 0.0 }, level = 5, drop_id = 303041 },
	{ config_id = 800, monster_id = 20011101, pos = { x = 1845.3, y = 194.6, z = -1375.6 }, rot = { x = 0.0, y = 0.0, z = 0.0 }, level = 5, drop_id = 303041 }
}

 
npcs = {
}

 
gadgets = {
	{ config_id = 1752, gadget_id = 70210032, pos = { x = 1842.6, y = 194.9, z = -1378.2 }, rot = { x = 0.0, y = 106.4, z = 0.0 }, level = 1, chest_drop_id = 403341, state = GadgetState.ChestLocked, isOneoff = true, persistent = true }
}

 
regions = {
	{ config_id = 182, shape = RegionShape.SPHERE, radius = 4.9, pos = { x = 1839.8, y = 195.0, z = -1376.8 } },
	{ config_id = 183, shape = RegionShape.SPHERE, radius = 5, pos = { x = 1837.2, y = 195.2, z = -1379.2 } },
	{ config_id = 286, shape = RegionShape.SPHERE, radius = 5, pos = { x = 1859.5, y = 194.6, z = -1366.6 } }
}

 
triggers = {
	{ name = "ENTER_REGION_182", event = EventType.EVENT_ENTER_REGION, source = "", condition = "condition_EVENT_ENTER_REGION_182", action = "" },
	{ name = "ANY_MONSTER_DIE_183", event = EventType.EVENT_ANY_MONSTER_DIE, source = "", condition = "condition_EVENT_ANY_MONSTER_DIE_183", action = "action_EVENT_ANY_MONSTER_DIE_183" },
	{ name = "CLIENT_EXECUTE_286", event = EventType.EVENT_CLIENT_EXECUTE, source = "ChestStateChange", condition = "", action = "action_EVENT_CLIENT_EXECUTE_286", trigger_count = 0 }
}

 
variables = {
}

 
 
 
 
 

 
init_config = {
	suite = 1,
	rand_suite = false,
	npcs = { }
}

 
 
 
 
 

suites = {
	{
		 
		 
		monsters = { 799, 800 },
		gadgets = { 1752 },
		regions = { 182, 183, 286 },
		triggers = { "ENTER_REGION_182", "ANY_MONSTER_DIE_183", "CLIENT_EXECUTE_286" },
		rand_weight = 100
	}
}

 
 
 
 
 

 
function condition_EVENT_ENTER_REGION_182(context, evt)
	if evt.param1 ~= 182 then return false end
	
	 
	if ScriptLib.GetRegionEntityCount(context, { region_eid = evt.source_eid, entity_type = EntityType.AVATAR }) < 1 then
		return false
	end
	
	return true
end

 

 
function condition_EVENT_ANY_MONSTER_DIE_183(context, evt)
	 
	if ScriptLib.GetGroupMonsterCountByGroupId(context, 133001101) ~= 0 then
		return false
	end
	
	return true
end

 
function action_EVENT_ANY_MONSTER_DIE_183(context, evt)
	 
	if 0 ~= ScriptLib.SetGadgetStateByConfigId(context, 1752, GadgetState.Default) then
			return -1
		end 
	
	return 0
end

 

 
function action_EVENT_CLIENT_EXECUTE_286(context, evt)
	if evt.param1 == 0 then
		local this_chest = ScriptLib.GetGadgetConfigId(context, { gadget_eid = evt.source_eid })
		local this_group = ScriptLib.GetContextGroupId(context)
		ScriptLib.SetGroupGadgetStateByConfigId(context, this_group, this_chest, GadgetState.Default)
		return 0
	end
end
