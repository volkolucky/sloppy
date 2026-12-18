 
 
 
 
 

 
monsters = {
	{ config_id = 828, monster_id = 20010301, pos = { x = 1967.1, y = 238.3, z = -386.0 }, rot = { x = 0.0, y = 197.8, z = 0.0 }, level = 7, drop_id = 303042 },
	{ config_id = 829, monster_id = 20010301, pos = { x = 1970.4, y = 237.8, z = -386.9 }, rot = { x = 0.0, y = 228.5, z = 0.0 }, level = 7, drop_id = 303042 }
}

 
npcs = {
}

 
gadgets = {
}

 
regions = {
	{ config_id = 295, shape = RegionShape.SPHERE, radius = 3, pos = { x = 1967.9, y = 237.8, z = -388.0 } }
}

 
triggers = {
	{ name = "ENTER_REGION_295", event = EventType.EVENT_ENTER_REGION, source = "", condition = "condition_EVENT_ENTER_REGION_295", action = "action_EVENT_ENTER_REGION_295" }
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
		regions = { 295 },
		triggers = { "ENTER_REGION_295" },
		rand_weight = 100
	}
}

 
 
 
 
 

 
function condition_EVENT_ENTER_REGION_295(context, evt)
	if evt.param1 ~= 295 then return false end
	
	 
	if ScriptLib.GetRegionEntityCount(context, { region_eid = evt.source_eid, entity_type = EntityType.AVATAR }) < 1 then
		return false
	end
	
	return true
end

 
function action_EVENT_ENTER_REGION_295(context, evt)
	 
	if 0 ~= ScriptLib.CreateMonster(context, { config_id = 828, delay_time = 0 }) then
	  return -1
	end
	
	 
	if 0 ~= ScriptLib.CreateMonster(context, { config_id = 829, delay_time = 0 }) then
	  return -1
	end
	
	return 0
end
