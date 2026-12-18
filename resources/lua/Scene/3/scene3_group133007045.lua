 
 
 
 
 

 
monsters = {
	{ config_id = 86, monster_id = 20011301, pos = { x = 2670.7, y = 211.9, z = 377.7 }, rot = { x = 0.0, y = 0.0, z = 0.0 }, level = 20, drop_id = 303005 }
}

 
npcs = {
}

 
gadgets = {
	{ config_id = 175, gadget_id = 70210022, pos = { x = 2670.9, y = 212.8, z = 381.8 }, rot = { x = 0.0, y = 161.5, z = 0.0 }, level = 1, chest_drop_id = 403325, isOneoff = true, persistent = true }
}

 
regions = {
	{ config_id = 24, shape = RegionShape.SPHERE, radius = 10, pos = { x = 2670.3, y = 212.8, z = 382.1 } },
	{ config_id = 34, shape = RegionShape.SPHERE, radius = 5, pos = { x = 2671.2, y = 212.6, z = 380.9 } }
}

 
triggers = {
	{ name = "ENTER_REGION_24", event = EventType.EVENT_ENTER_REGION, source = "", condition = "condition_EVENT_ENTER_REGION_24", action = "action_EVENT_ENTER_REGION_24", tlog_tag = "风龙_45_营地_触发" },
	{ name = "ANY_MONSTER_DIE_34", event = EventType.EVENT_ANY_MONSTER_DIE, source = "", condition = "condition_EVENT_ANY_MONSTER_DIE_34", action = "action_EVENT_ANY_MONSTER_DIE_34", tlog_tag = "风龙_45_营地_成功" }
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
		gadgets = { 175 },
		regions = { 24, 34 },
		triggers = { "ENTER_REGION_24", "ANY_MONSTER_DIE_34" },
		rand_weight = 100
	}
}

 
 
 
 
 

 
function condition_EVENT_ENTER_REGION_24(context, evt)
	if evt.param1 ~= 24 then return false end
	
	 
	if ScriptLib.GetRegionEntityCount(context, { region_eid = evt.source_eid, entity_type = EntityType.AVATAR }) < 1 then
		return false
	end
	
	return true
end

 
function action_EVENT_ENTER_REGION_24(context, evt)
	 
	if 0 ~= ScriptLib.SetGadgetStateByConfigId(context, 175, GadgetState.ChestLocked) then
			return -1
		end 
	
	 
	if 0 ~= ScriptLib.CreateMonster(context, { config_id = 86, delay_time = 0 }) then
	  return -1
	end
	
	return 0
end

 
function condition_EVENT_ANY_MONSTER_DIE_34(context, evt)
	 
	if ScriptLib.GetGroupMonsterCount(context) ~= 0 then
		return false
	end
	
	return true
end

 
function action_EVENT_ANY_MONSTER_DIE_34(context, evt)
	 
	if 0 ~= ScriptLib.SetGadgetStateByConfigId(context, 175, GadgetState.Default) then
			return -1
		end 
	
	return 0
end
