 
 
 
 
 

 
monsters = {
	{ config_id = 159, monster_id = 20011001, pos = { x = 2144.7, y = 226.3, z = 29.0 }, rot = { x = 0.0, y = 0.0, z = 0.0 }, level = 20, drop_id = 303005 },
	{ config_id = 160, monster_id = 20011001, pos = { x = 2148.1, y = 226.4, z = 24.9 }, rot = { x = 0.0, y = 0.0, z = 0.0 }, level = 20, drop_id = 303005 }
}

 
npcs = {
}

 
gadgets = {
	{ config_id = 387, gadget_id = 70210012, pos = { x = 2149.2, y = 226.3, z = 28.5 }, rot = { x = 0.0, y = 243.4, z = 0.0 }, level = 1, chest_drop_id = 403305, isOneoff = true }
}

 
regions = {
	{ config_id = 55, shape = RegionShape.SPHERE, radius = 5, pos = { x = 2145.8, y = 226.6, z = 29.6 } },
	{ config_id = 56, shape = RegionShape.SPHERE, radius = 5, pos = { x = 2147.1, y = 226.6, z = 24.6 } }
}

 
triggers = {
	{ name = "ENTER_REGION_55", event = EventType.EVENT_ENTER_REGION, source = "", condition = "condition_EVENT_ENTER_REGION_55", action = "action_EVENT_ENTER_REGION_55", tlog_tag = "风龙_101_伏击_触发" },
	{ name = "ANY_MONSTER_DIE_56", event = EventType.EVENT_ANY_MONSTER_DIE, source = "", condition = "condition_EVENT_ANY_MONSTER_DIE_56", action = "action_EVENT_ANY_MONSTER_DIE_56", tlog_tag = "风龙_101_伏击_成功" }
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
		gadgets = { 387 },
		regions = { 55, 56 },
		triggers = { "ENTER_REGION_55", "ANY_MONSTER_DIE_56" },
		rand_weight = 100
	}
}

 
 
 
 
 

 
function condition_EVENT_ENTER_REGION_55(context, evt)
	if evt.param1 ~= 55 then return false end
	
	 
	if ScriptLib.GetRegionEntityCount(context, { region_eid = evt.source_eid, entity_type = EntityType.AVATAR }) < 1 then
		return false
	end
	
	return true
end

 
function action_EVENT_ENTER_REGION_55(context, evt)
	 
	if 0 ~= ScriptLib.SetGadgetStateByConfigId(context, 387, GadgetState.ChestLocked) then
			return -1
		end 
	
	 
	if 0 ~= ScriptLib.CreateMonster(context, { config_id = 159, delay_time = 0 }) then
	  return -1
	end
	
	 
	if 0 ~= ScriptLib.CreateMonster(context, { config_id = 160, delay_time = 1 }) then
	  return -1
	end
	
	return 0
end

 
function condition_EVENT_ANY_MONSTER_DIE_56(context, evt)
	 
	if ScriptLib.GetGroupMonsterCount(context) ~= 0 then
		return false
	end
	
	return true
end

 
function action_EVENT_ANY_MONSTER_DIE_56(context, evt)
	 
	if 0 ~= ScriptLib.SetGadgetStateByConfigId(context, 387, GadgetState.Default) then
			return -1
		end 
	
	return 0
end
