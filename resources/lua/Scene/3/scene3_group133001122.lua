 
 
 
 
 

 
monsters = {
}

 
npcs = {
}

 
gadgets = {
}

 
regions = {
	{ config_id = 147, shape = RegionShape.SPHERE, radius = 4, pos = { x = 2001.5, y = 214.4, z = -1126.7 } }
}

 
triggers = {
	{ name = "ENTER_REGION_147", event = EventType.EVENT_ENTER_REGION, source = "", condition = "condition_EVENT_ENTER_REGION_147", action = "action_EVENT_ENTER_REGION_147" }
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

 
 
 
 
 

 
function condition_EVENT_ENTER_REGION_147(context, evt)
	if evt.param1 ~= 147 then return false end
	
	 
	if ScriptLib.GetRegionEntityCount(context, { region_eid = evt.source_eid, entity_type = EntityType.AVATAR }) < 1 then
		return false
	end
	
	return true
end

 
function action_EVENT_ENTER_REGION_147(context, evt)
	 
	if 0 ~= ScriptLib.CreateGadget(context, { config_id = 1985 }) then
	  return -1
	end
	
	return 0
end
