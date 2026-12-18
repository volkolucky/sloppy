 
 
 
 
 

 
monsters = {
	{ config_id = 547, monster_id = 20011101, pos = { x = 2474.3, y = 298.5, z = -1552.5 }, rot = { x = 0.0, y = 0.0, z = 0.0 }, level = 11 }
}

 
npcs = {
}

 
gadgets = {
}

 
regions = {
	{ config_id = 99, shape = RegionShape.SPHERE, radius = 5, pos = { x = 2473.8, y = 294.0, z = -1554.4 } }
}

 
triggers = {
	{ name = "ENTER_REGION_99", event = EventType.EVENT_ENTER_REGION, source = "", condition = "condition_EVENT_ENTER_REGION_99", action = "action_EVENT_ENTER_REGION_99" }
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
		regions = { 99 },
		triggers = { "ENTER_REGION_99" },
		rand_weight = 100
	}
}

 
 
 
 
 

 
function condition_EVENT_ENTER_REGION_99(context, evt)
	if evt.param1 ~= 99 then return false end
	
	 
	if ScriptLib.GetRegionEntityCount(context, { region_eid = evt.source_eid, entity_type = EntityType.AVATAR }) < 1 then
		return false
	end
	
	return true
end

 
function action_EVENT_ENTER_REGION_99(context, evt)
	 
	if 0 ~= ScriptLib.CreateMonster(context, { config_id = 547, delay_time = 0 }) then
	  return -1
	end
	
	 
	if 0 ~= ScriptLib.CreateMonster(context, { config_id = 545, delay_time = 0 }) then
	  return -1
	end
	
	return 0
end
