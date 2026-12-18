 
 
 
 
 

 
monsters = {
}

 
npcs = {
}

 
gadgets = {
}

 
regions = {
	{ config_id = 20, shape = RegionShape.SPHERE, radius = 10, pos = { x = 2608.6, y = 214.4, z = -1420.8 } }
}

 
triggers = {
	{ name = "ENTER_REGION_20", event = EventType.EVENT_ENTER_REGION, source = "", condition = "condition_EVENT_ENTER_REGION_20", action = "action_EVENT_ENTER_REGION_20" }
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
		regions = { 20 },
		triggers = { "ENTER_REGION_20" },
		rand_weight = 100
	}
}

 
 
 
 
 

 
function condition_EVENT_ENTER_REGION_20(context, evt)
	if evt.param1 ~= 20 then return false end
	
	 
	if ScriptLib.GetRegionEntityCount(context, { region_eid = evt.source_eid, entity_type = EntityType.AVATAR }) < 1 then
		return false
	end
	
	return true
end

 
function action_EVENT_ENTER_REGION_20(context, evt)
	 
	if 0 ~= ScriptLib.CreateMonster(context, { config_id = 305, delay_time = 0 }) then
	  return -1
	end
	
	return 0
end
