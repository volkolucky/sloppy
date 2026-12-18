 
 
 
 
 

 
monsters = {
}

 
npcs = {
}

 
gadgets = {
}

 
regions = {
	{ config_id = 126, shape = RegionShape.SPHERE, radius = 13.2, pos = { x = 2002.7, y = 203.5, z = -857.8 } }
}

 
triggers = {
	{ name = "ENTER_REGION_126", event = EventType.EVENT_ENTER_REGION, source = "", condition = "condition_EVENT_ENTER_REGION_126", action = "action_EVENT_ENTER_REGION_126" }
}

 
variables = {
}

 
 
 
 
 

 
init_config = {
	suite = 1,
	rand_suite = false,
	npcs = { }
}

 
 
 
 
 

suites = {
	{
		 
		 
		monsters = { },
		gadgets = { },
		regions = { 126 },
		triggers = { "ENTER_REGION_126" },
		rand_weight = 100
	}
}

 
 
 
 
 

 
function condition_EVENT_ENTER_REGION_126(context, evt)
	if evt.param1 ~= 126 then return false end
	
	 
	if ScriptLib.GetRegionEntityCount(context, { region_eid = evt.source_eid, entity_type = EntityType.AVATAR }) < 1 then
		return false
	end
	
	return true
end

 
function action_EVENT_ENTER_REGION_126(context, evt)
	 
	if 0 ~= ScriptLib.CreateMonster(context, { config_id = 265, delay_time = 0 }) then
	  return -1
	end
	
	return 0
end
