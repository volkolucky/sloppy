 
 
 
 
 

 
monsters = {
	{ config_id = 801, monster_id = 20011101, pos = { x = 1752.5, y = 194.8, z = -1529.9 }, rot = { x = 0.0, y = 0.0, z = 0.0 }, level = 5, drop_id = 303041 },
	{ config_id = 802, monster_id = 20010801, pos = { x = 1753.6, y = 195.5, z = -1514.9 }, rot = { x = 0.0, y = 0.0, z = 0.0 }, level = 5, drop_id = 303041 }
}

 
npcs = {
}

 
gadgets = {
	{ config_id = 2199, gadget_id = 70210032, pos = { x = 1750.4, y = 195.5, z = -1522.5 }, rot = { x = 0.0, y = 106.4, z = 0.0 }, level = 1, chest_drop_id = 403341, state = GadgetState.ChestLocked, isOneoff = true, persistent = true }
}

 
regions = {
	{ config_id = 184, shape = RegionShape.SPHERE, radius = 4.9, pos = { x = 1723.1, y = 196.3, z = -1541.8 } },
	{ config_id = 185, shape = RegionShape.SPHERE, radius = 5, pos = { x = 1721.6, y = 195.4, z = -1547.1 } },
	{ config_id = 306, shape = RegionShape.SPHERE, radius = 5, pos = { x = 1724.1, y = 194.6, z = -1570.1 } }
}

 
triggers = {
	{ name = "ENTER_REGION_184", event = EventType.EVENT_ENTER_REGION, source = "", condition = "condition_EVENT_ENTER_REGION_184", action = "" },
	{ name = "ANY_MONSTER_DIE_185", event = EventType.EVENT_ANY_MONSTER_DIE, source = "", condition = "condition_EVENT_ANY_MONSTER_DIE_185", action = "action_EVENT_ANY_MONSTER_DIE_185" },
	{ name = "CLIENT_EXECUTE_306", event = EventType.EVENT_CLIENT_EXECUTE, source = "ChestStateChange", condition = "", action = "action_EVENT_CLIENT_EXECUTE_306", trigger_count = 0 }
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
		 
		 
		monsters = { 801, 802 },
		gadgets = { 2199 },
		regions = { 184, 185, 306 },
		triggers = { "ENTER_REGION_184", "ANY_MONSTER_DIE_185", "CLIENT_EXECUTE_306" },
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

 
 
 
 
 

 
function condition_EVENT_ENTER_REGION_184(context, evt)
	if evt.param1 ~= 184 then return false end
	
	 
	if ScriptLib.GetRegionEntityCount(context, { region_eid = evt.source_eid, entity_type = EntityType.AVATAR }) < 1 then
		return false
	end
	
	return true
end

 

 
function condition_EVENT_ANY_MONSTER_DIE_185(context, evt)
	 
	if ScriptLib.GetGroupMonsterCountByGroupId(context, 133001158) ~= 0 then
		return false
	end
	
	return true
end

 
function action_EVENT_ANY_MONSTER_DIE_185(context, evt)
	 
	if 0 ~= ScriptLib.SetGadgetStateByConfigId(context, 2199, GadgetState.Default) then
			return -1
		end 
	
	return 0
end

 

 
function action_EVENT_CLIENT_EXECUTE_306(context, evt)
	if evt.param1 == 0 then
		local this_chest = ScriptLib.GetGadgetConfigId(context, { gadget_eid = evt.source_eid })
		local this_group = ScriptLib.GetContextGroupId(context)
		ScriptLib.SetGroupGadgetStateByConfigId(context, this_group, this_chest, GadgetState.Default)
		return 0
	end
end
