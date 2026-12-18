 
 
 
 
 

 
monsters = {
}

 
npcs = {
}

 
gadgets = {
}

 
regions = {
	{ config_id = 158, shape = RegionShape.SPHERE, radius = 15.4, pos = { x = 1921.2, y = 207.3, z = -729.4 } }
}

 
triggers = {
	{ name = "ENTER_REGION_158", event = EventType.EVENT_ENTER_REGION, source = "", condition = "condition_EVENT_ENTER_REGION_158", action = "action_EVENT_ENTER_REGION_158" }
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
		regions = { 158 },
		triggers = { "ENTER_REGION_158" },
		rand_weight = 100
	}
}

 
 
 
 
 

 
function condition_EVENT_ENTER_REGION_158(context, evt)
	if evt.param1 ~= 158 then return false end
	
	 
	if ScriptLib.GetRegionEntityCount(context, { region_eid = evt.source_eid, entity_type = EntityType.AVATAR }) < 1 then
		return false
	end
	
	return true
end

 
function action_EVENT_ENTER_REGION_158(context, evt)
		 
		if 0 ~= ScriptLib.RefreshGroup(context, { group_id = 133002152, suite = 2 }) then
			return -1
		end
	
	return 0
end
