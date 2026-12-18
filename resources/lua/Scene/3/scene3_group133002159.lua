 
 
 
 
 

 
monsters = {
	{ config_id = 471, monster_id = 20010401, pos = { x = 1804.4, y = 257.2, z = -681.2 }, rot = { x = 0.0, y = 0.0, z = 0.0 }, level = 8 }
}

 
npcs = {
}

 
gadgets = {
}

 
regions = {
	{ config_id = 159, shape = RegionShape.SPHERE, radius = 5, pos = { x = 1806.7, y = 256.6, z = -680.9 } }
}

 
triggers = {
	{ name = "ENTER_REGION_159", event = EventType.EVENT_ENTER_REGION, source = "", condition = "condition_EVENT_ENTER_REGION_159", action = "action_EVENT_ENTER_REGION_159" }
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
		regions = { 159 },
		triggers = { "ENTER_REGION_159" },
		rand_weight = 100
	}
}

 
 
 
 
 

 
function condition_EVENT_ENTER_REGION_159(context, evt)
	if evt.param1 ~= 159 then return false end
	
	 
	if ScriptLib.GetRegionEntityCount(context, { region_eid = evt.source_eid, entity_type = EntityType.AVATAR }) < 1 then
		return false
	end
	
	return true
end

 
function action_EVENT_ENTER_REGION_159(context, evt)
	 
	if 0 ~= ScriptLib.CreateMonster(context, { config_id = 471, delay_time = 1 }) then
	  return -1
	end
	
	return 0
end
