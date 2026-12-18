 
 
 
 
 

 
monsters = {
	{ config_id = 26, monster_id = 20011201, pos = { x = 167.7, y = 57.0, z = 340.0 }, rot = { x = 0.0, y = 174.5, z = 0.0 }, level = 0 },
	{ config_id = 27, monster_id = 20011201, pos = { x = 171.0, y = 57.0, z = 340.8 }, rot = { x = 0.0, y = 174.5, z = 0.0 }, level = 0 },
	{ config_id = 28, monster_id = 20011201, pos = { x = 173.9, y = 57.0, z = 337.8 }, rot = { x = 0.0, y = 174.5, z = 0.0 }, level = 0 }
}

 
npcs = {
}

 
gadgets = {
}

 
regions = {
	{ config_id = 30, shape = RegionShape.SPHERE, radius = 9.59, pos = { x = 165.9, y = 57.0, z = 341.5 } },
	{ config_id = 38, shape = RegionShape.SPHERE, radius = 5, pos = { x = 170.2, y = 57.0, z = 338.3 } }
}

 
triggers = {
	{ name = "ENTER_REGION_30", event = EventType.EVENT_ENTER_REGION, source = "", condition = "condition_EVENT_ENTER_REGION_30", action = "action_EVENT_ENTER_REGION_30" },
	{ name = "ANY_MONSTER_DIE_38", event = EventType.EVENT_ANY_MONSTER_DIE, source = "", condition = "condition_EVENT_ANY_MONSTER_DIE_38", action = "action_EVENT_ANY_MONSTER_DIE_38" }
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
		gadgets = { },
		regions = { 30, 38 },
		triggers = { "ENTER_REGION_30", "ANY_MONSTER_DIE_38" },
		rand_weight = 100
	}
}

 
 
 
 
 

 
function condition_EVENT_ENTER_REGION_30(context, evt)
	if evt.param1 ~= 30 then return false end
	
	 
	if ScriptLib.GetRegionEntityCount(context, { region_eid = evt.source_eid, entity_type = EntityType.AVATAR }) < 1 then
		return false
	end
	
	return true
end

 
function action_EVENT_ENTER_REGION_30(context, evt)
	 
	if 0 ~= ScriptLib.CreateMonster(context, { config_id = 26, delay_time = 0 }) then
	  return -1
	end
	
	 
	if 0 ~= ScriptLib.CreateMonster(context, { config_id = 27, delay_time = 0 }) then
	  return -1
	end
	
	 
	if 0 ~= ScriptLib.CreateMonster(context, { config_id = 28, delay_time = 0 }) then
	  return -1
	end
	
	return 0
end

 
function condition_EVENT_ANY_MONSTER_DIE_38(context, evt)
	 
	if ScriptLib.GetGroupMonsterCount(context) ~= 0 then
		return false
	end
	
	return true
end

 
function action_EVENT_ANY_MONSTER_DIE_38(context, evt)
	 
	if 0 ~= ScriptLib.SetGroupGadgetStateByConfigId(context, 220014002, 35, GadgetState.Default) then
			return -1
		end 
	
	 
	if 0 ~= ScriptLib.SetGroupGadgetStateByConfigId(context, 220014002, 26, GadgetState.GearStart) then
			return -1
		end 
	
	 
	if 0 ~= ScriptLib.SetWorktopOptionsByGroupId(context, 220014002, 35, {9}) then
		return -1
	end
	
	return 0
end
