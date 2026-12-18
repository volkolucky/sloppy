 
 
 
 
 

 
monsters = {
	{ config_id = 1100, monster_id = 20010501, pos = { x = 2159.3, y = 225.4, z = -1352.8 }, rot = { x = 0.0, y = 0.0, z = 0.0 }, level = 5, drop_id = 303041 },
	{ config_id = 1101, monster_id = 20010501, pos = { x = 2159.6, y = 225.8, z = -1350.1 }, rot = { x = 0.0, y = 0.0, z = 0.0 }, level = 5, drop_id = 303041 }
}

 
npcs = {
}

 
gadgets = {
}

 
regions = {
	{ config_id = 278, shape = RegionShape.SPHERE, radius = 5, pos = { x = 2161.0, y = 226.2, z = -1351.2 } }
}

 
triggers = {
	{ name = "ENTER_REGION_278", event = EventType.EVENT_ENTER_REGION, source = "", condition = "condition_EVENT_ENTER_REGION_278", action = "action_EVENT_ENTER_REGION_278" }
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
		regions = { 278 },
		triggers = { "ENTER_REGION_278" },
		rand_weight = 100
	}
}

 
 
 
 
 

 
function condition_EVENT_ENTER_REGION_278(context, evt)
	if evt.param1 ~= 278 then return false end
	
	 
	if ScriptLib.GetRegionEntityCount(context, { region_eid = evt.source_eid, entity_type = EntityType.AVATAR }) < 1 then
		return false
	end
	
	return true
end

 
function action_EVENT_ENTER_REGION_278(context, evt)
	 
	if 0 ~= ScriptLib.CreateMonster(context, { config_id = 1100, delay_time = 0 }) then
	  return -1
	end
	
	 
	if 0 ~= ScriptLib.CreateMonster(context, { config_id = 1101, delay_time = 0 }) then
	  return -1
	end
	
	return 0
end
