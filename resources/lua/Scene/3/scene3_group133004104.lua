 
 
 
 
 

 
monsters = {
	{ config_id = 268, monster_id = 20010801, pos = { x = 2122.9, y = 212.1, z = -558.0 }, rot = { x = 0.0, y = 39.1, z = 0.0 }, level = 11, drop_id = 303043, disableWander = true },
	{ config_id = 269, monster_id = 20010801, pos = { x = 2125.9, y = 212.1, z = -560.4 }, rot = { x = 0.0, y = 338.7, z = 0.0 }, level = 11, drop_id = 303043, disableWander = true },
	{ config_id = 270, monster_id = 20010801, pos = { x = 2125.5, y = 212.1, z = -558.0 }, rot = { x = 0.0, y = 41.5, z = 0.0 }, level = 11, drop_id = 303043, disableWander = true }
}

 
npcs = {
}

 
gadgets = {
	{ config_id = 398, gadget_id = 70290008, pos = { x = 2126.3, y = 212.1, z = -551.5 }, rot = { x = 0.0, y = 0.0, z = 0.0 }, level = 1 },
	{ config_id = 399, gadget_id = 70500000, pos = { x = 2126.3, y = 212.1, z = -551.5 }, rot = { x = 0.0, y = 0.0, z = 0.0 }, level = 1, point_type = 3008, owner = 398 },
	{ config_id = 447, gadget_id = 70210032, pos = { x = 2124.4, y = 211.6, z = -559.3 }, rot = { x = 0.0, y = 41.3, z = 0.0 }, level = 1, chest_drop_id = 403343, isOneoff = true, persistent = true }
}

 
regions = {
	{ config_id = 146, shape = RegionShape.SPHERE, radius = 3, pos = { x = 2124.4, y = 212.1, z = -559.2 } },
	{ config_id = 147, shape = RegionShape.SPHERE, radius = 5, pos = { x = 2126.0, y = 212.1, z = -557.0 } }
}

 
triggers = {
	{ name = "ENTER_REGION_146", event = EventType.EVENT_ENTER_REGION, source = "", condition = "condition_EVENT_ENTER_REGION_146", action = "action_EVENT_ENTER_REGION_146", tlog_tag = "奔狼岭_104_封印宝箱_触发" },
	{ name = "ANY_MONSTER_DIE_147", event = EventType.EVENT_ANY_MONSTER_DIE, source = "", condition = "condition_EVENT_ANY_MONSTER_DIE_147", action = "action_EVENT_ANY_MONSTER_DIE_147", tlog_tag = "奔狼岭_104_封印宝箱_结算" }
}

 
variables = {
}

 
 
 
 
 

 
init_config = {
	suite = 1,
	rand_suite = true,
	npcs = { }
}

 
 
 
 
 

suites = {
	{
		 
		 
		monsters = { },
		gadgets = { 398, 399, 447 },
		regions = { 146, 147 },
		triggers = { "ENTER_REGION_146", "ANY_MONSTER_DIE_147" },
		rand_weight = 100
	}
}

 
 
 
 
 

 
function condition_EVENT_ENTER_REGION_146(context, evt)
	if evt.param1 ~= 146 then return false end
	
	 
	if ScriptLib.GetRegionEntityCount(context, { region_eid = evt.source_eid, entity_type = EntityType.AVATAR }) < 1 then
		return false
	end
	
	return true
end

 
function action_EVENT_ENTER_REGION_146(context, evt)
	 
	if 0 ~= ScriptLib.SetGadgetStateByConfigId(context, 447, GadgetState.ChestLocked) then
			return -1
		end 
	
	 
	if 0 ~= ScriptLib.CreateMonster(context, { config_id = 268, delay_time = 0 }) then
	  return -1
	end
	
	 
	if 0 ~= ScriptLib.CreateMonster(context, { config_id = 269, delay_time = 0 }) then
	  return -1
	end
	
	 
	if 0 ~= ScriptLib.CreateMonster(context, { config_id = 270, delay_time = 0 }) then
	  return -1
	end
	
	return 0
end

 
function condition_EVENT_ANY_MONSTER_DIE_147(context, evt)
	 
	if ScriptLib.GetGroupMonsterCount(context) ~= 0 then
		return false
	end
	
	return true
end

 
function action_EVENT_ANY_MONSTER_DIE_147(context, evt)
	 
	if 0 ~= ScriptLib.ChangeGroupGadget(context, { config_id = 447, state = GadgetState.Default }) then
		return -1
	end
	
	return 0
end
