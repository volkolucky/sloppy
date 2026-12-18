 
 
 
 
 

 
monsters = {
	{ config_id = 359, monster_id = 20010302, pos = { x = 2071.8, y = 203.8, z = -1259.2 }, rot = { x = 0.0, y = 0.0, z = 0.0 }, level = 3, drop_id = 303041 },
	{ config_id = 360, monster_id = 20010302, pos = { x = 2076.9, y = 204.8, z = -1262.5 }, rot = { x = 0.0, y = 0.0, z = 0.0 }, level = 3, drop_id = 303041 }
}

 
npcs = {
}

 
gadgets = {
}

 
regions = {
	{ config_id = 79, shape = RegionShape.SPHERE, radius = 7.6, pos = { x = 2073.9, y = 204.2, z = -1261.3 } }
}

 
triggers = {
	{ name = "ENTER_REGION_79", event = EventType.EVENT_ENTER_REGION, source = "", condition = "condition_EVENT_ENTER_REGION_79", action = "action_EVENT_ENTER_REGION_79" }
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
		regions = { },
		triggers = { },
		rand_weight = 100
	}
}

 
 
 
 
 

 
function condition_EVENT_ENTER_REGION_79(context, evt)
	if evt.param1 ~= 79 then return false end
	
	 
	if ScriptLib.GetRegionEntityCount(context, { region_eid = evt.source_eid, entity_type = EntityType.AVATAR }) < 1 then
		return false
	end
	
	return true
end

 
function action_EVENT_ENTER_REGION_79(context, evt)
	 
	if 0 ~= ScriptLib.CreateMonster(context, { config_id = 359, delay_time = 0 }) then
	  return -1
	end
	
	 
	if 0 ~= ScriptLib.CreateMonster(context, { config_id = 360, delay_time = 0 }) then
	  return -1
	end
	
	return 0
end
