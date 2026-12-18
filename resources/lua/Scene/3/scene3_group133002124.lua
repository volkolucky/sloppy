 
 
 
 
 

 
monsters = {
	{ config_id = 318, monster_id = 28030101, pos = { x = 1810.1, y = 254.6, z = -962.8 }, rot = { x = 0.0, y = 0.0, z = 0.0 }, level = 5, pose_id = 901 },
	{ config_id = 321, monster_id = 28030101, pos = { x = 1771.9, y = 271.2, z = -845.3 }, rot = { x = 0.0, y = 210.3, z = 0.0 }, level = 5, pose_id = 901 },
	{ config_id = 322, monster_id = 28030101, pos = { x = 1781.2, y = 271.2, z = -839.7 }, rot = { x = 0.0, y = 213.0, z = 0.0 }, level = 5, pose_id = 901 }
}

 
npcs = {
}

 
gadgets = {
}

 
regions = {
	{ config_id = 141, shape = RegionShape.SPHERE, radius = 8.3, pos = { x = 1853.9, y = 232.3, z = -904.2 } },
	{ config_id = 142, shape = RegionShape.SPHERE, radius = 5.3, pos = { x = 1872.3, y = 231.4, z = -904.3 } }
}

 
triggers = {
	{ name = "ENTER_REGION_141", event = EventType.EVENT_ENTER_REGION, source = "", condition = "condition_EVENT_ENTER_REGION_141", action = "action_EVENT_ENTER_REGION_141" },
	{ name = "ENTER_REGION_142", event = EventType.EVENT_ENTER_REGION, source = "", condition = "condition_EVENT_ENTER_REGION_142", action = "action_EVENT_ENTER_REGION_142" }
}

 
variables = {
	{ name = "door1", value = 0, persistent = false }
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
		regions = { 141, 142 },
		triggers = { "ENTER_REGION_141", "ENTER_REGION_142" },
		rand_weight = 100
	}
}

 
 
 
 
 

 
function condition_EVENT_ENTER_REGION_141(context, evt)
	if evt.param1 ~= 141 then return false end
	
	 
	if ScriptLib.GetRegionEntityCount(context, { region_eid = evt.source_eid, entity_type = EntityType.AVATAR }) < 1 then
		return false
	end
	
	 
	if ScriptLib.GetGroupVariableValue(context, "door1") ~= 1 then
			return false
	end
	
	return true
end

 
function action_EVENT_ENTER_REGION_141(context, evt)
	 
	if 0 ~= ScriptLib.CreateMonster(context, { config_id = 318, delay_time = 0 }) then
	  return -1
	end
	
	 
	if 0 ~= ScriptLib.CreateMonster(context, { config_id = 319, delay_time = 1 }) then
	  return -1
	end
	
	 
	if 0 ~= ScriptLib.CreateMonster(context, { config_id = 320, delay_time = 0 }) then
	  return -1
	end
	
	 
	if 0 ~= ScriptLib.CreateMonster(context, { config_id = 321, delay_time = 1 }) then
	  return -1
	end
	
	 
	if 0 ~= ScriptLib.CreateMonster(context, { config_id = 322, delay_time = 2 }) then
	  return -1
	end
	
	return 0
end

 
function condition_EVENT_ENTER_REGION_142(context, evt)
	if evt.param1 ~= 142 then return false end
	
	 
	if ScriptLib.GetRegionEntityCount(context, { region_eid = evt.source_eid, entity_type = EntityType.AVATAR }) < 1 then
		return false
	end
	
	return true
end

 
function action_EVENT_ENTER_REGION_142(context, evt)
	 
	if 0 ~= ScriptLib.SetGroupVariableValue(context, "door1", 1) then
	  return -1
	end
	
	return 0
end
