 
 
 
 
 

 
monsters = {
	{ config_id = 915, monster_id = 20011201, pos = { x = 2688.7, y = 263.0, z = -1350.6 }, rot = { x = 0.0, y = 183.9, z = 0.0 }, level = 13, drop_id = 303043 },
	{ config_id = 916, monster_id = 20011201, pos = { x = 2689.1, y = 263.2, z = -1354.2 }, rot = { x = 0.0, y = 343.1, z = 0.0 }, level = 13, drop_id = 303043 },
	{ config_id = 917, monster_id = 20011301, pos = { x = 2685.9, y = 263.4, z = -1352.1 }, rot = { x = 0.0, y = 93.0, z = 0.0 }, level = 13, drop_id = 303043 }
}

 
npcs = {
}

 
gadgets = {
	{ config_id = 3010, gadget_id = 70210031, pos = { x = 2688.1, y = 263.2, z = -1352.3 }, rot = { x = 0.0, y = 67.4, z = 0.0 }, level = 1, chest_drop_id = 403322, isOneoff = true }
}

 
regions = {
	{ config_id = 182, shape = RegionShape.SPHERE, radius = 3, pos = { x = 2688.6, y = 263.2, z = -1352.8 } },
	{ config_id = 183, shape = RegionShape.SPHERE, radius = 5, pos = { x = 2687.7, y = 263.3, z = -1353.2 } }
}

 
triggers = {
	{ name = "ENTER_REGION_182", event = EventType.EVENT_ENTER_REGION, source = "", condition = "condition_EVENT_ENTER_REGION_182", action = "action_EVENT_ENTER_REGION_182", tlog_tag = "望风山地_270_移动精灵_开始" },
	{ name = "ANY_MONSTER_DIE_183", event = EventType.EVENT_ANY_MONSTER_DIE, source = "", condition = "condition_EVENT_ANY_MONSTER_DIE_183", action = "action_EVENT_ANY_MONSTER_DIE_183", tlog_tag = "望风山地_270_移动精灵_结束" }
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
		 
		 
		monsters = { },
		gadgets = { 3010 },
		regions = { 182, 183 },
		triggers = { "ENTER_REGION_182", "ANY_MONSTER_DIE_183" },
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

 
 
 
 
 

 
function condition_EVENT_ENTER_REGION_182(context, evt)
	if evt.param1 ~= 182 then return false end
	
	 
	if ScriptLib.GetRegionEntityCount(context, { region_eid = evt.source_eid, entity_type = EntityType.AVATAR }) < 1 then
		return false
	end
	
	return true
end

 
function action_EVENT_ENTER_REGION_182(context, evt)
	 
	if 0 ~= ScriptLib.CreateMonster(context, { config_id = 915, delay_time = 0 }) then
	  return -1
	end
	
	 
	if 0 ~= ScriptLib.CreateMonster(context, { config_id = 916, delay_time = 0 }) then
	  return -1
	end
	
	 
	if 0 ~= ScriptLib.CreateMonster(context, { config_id = 917, delay_time = 0 }) then
	  return -1
	end
	
	 
	if 0 ~= ScriptLib.SetGadgetStateByConfigId(context, 3010, GadgetState.ChestLocked) then
			return -1
		end 
	
		 
		if 0 ~= ScriptLib.KillEntityByConfigId(context, { config_id = 3389 }) then
		    return -1
		end
		
	
	return 0
end

 
function condition_EVENT_ANY_MONSTER_DIE_183(context, evt)
	 
	if ScriptLib.GetGroupMonsterCount(context) ~= 0 then
		return false
	end
	
	return true
end

 
function action_EVENT_ANY_MONSTER_DIE_183(context, evt)
	 
	if 0 ~= ScriptLib.ChangeGroupGadget(context, { config_id = 3010, state = GadgetState.Default }) then
		return -1
	end
	
	return 0
end
