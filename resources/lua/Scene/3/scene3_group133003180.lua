 
 
 
 
 

 
monsters = {
	{ config_id = 715, monster_id = 20010501, pos = { x = 2408.6, y = 297.8, z = -1713.8 }, rot = { x = 0.0, y = 0.0, z = 0.0 }, level = 13, drop_id = 303043 },
	{ config_id = 716, monster_id = 20010501, pos = { x = 2410.9, y = 297.8, z = -1709.3 }, rot = { x = 0.0, y = 0.0, z = 0.0 }, level = 13, drop_id = 303043 },
	{ config_id = 717, monster_id = 20010501, pos = { x = 2407.2, y = 297.8, z = -1709.8 }, rot = { x = 0.0, y = 0.0, z = 0.0 }, level = 13, drop_id = 303043 }
}

 
npcs = {
}

 
gadgets = {
}

 
regions = {
	{ config_id = 150, shape = RegionShape.SPHERE, radius = 5, pos = { x = 2412.1, y = 297.8, z = -1711.0 } }
}

 
triggers = {
	{ name = "ENTER_REGION_150", event = EventType.EVENT_ENTER_REGION, source = "", condition = "condition_EVENT_ENTER_REGION_150", action = "action_EVENT_ENTER_REGION_150" }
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
		regions = { 150 },
		triggers = { "ENTER_REGION_150" },
		rand_weight = 100
	}
}

 
 
 
 
 

 
function condition_EVENT_ENTER_REGION_150(context, evt)
	if evt.param1 ~= 150 then return false end
	
	 
	if ScriptLib.GetRegionEntityCount(context, { region_eid = evt.source_eid, entity_type = EntityType.AVATAR }) < 1 then
		return false
	end
	
	return true
end

 
function action_EVENT_ENTER_REGION_150(context, evt)
	 
	if 0 ~= ScriptLib.CreateMonster(context, { config_id = 716, delay_time = 0 }) then
	  return -1
	end
	
	 
	if 0 ~= ScriptLib.CreateMonster(context, { config_id = 715, delay_time = 0 }) then
	  return -1
	end
	
	 
	if 0 ~= ScriptLib.CreateMonster(context, { config_id = 717, delay_time = 0 }) then
	  return -1
	end
	
	return 0
end
