 
 
 
 
 

 
monsters = {
}

 
npcs = {
}

 
gadgets = {
	{ config_id = 441, gadget_id = 70710002, pos = { x = 2911.6, y = 211.9, z = 30.3 }, rot = { x = 0.0, y = 29.8, z = 0.0 }, level = 1, route_id = 3007089, save_route = true },
	{ config_id = 602, gadget_id = 70900042, pos = { x = 3007.1, y = 208.6, z = 171.4 }, rot = { x = 0.0, y = 346.4, z = 0.0 }, level = 1 }
}

 
regions = {
	{ config_id = 66, shape = RegionShape.SPHERE, radius = 5, pos = { x = 2912.2, y = 208.5, z = 30.2 } },
	{ config_id = 67, shape = RegionShape.SPHERE, radius = 5, pos = { x = 2979.8, y = 210.5, z = 65.0 } }
}

 
triggers = {
	{ name = "ENTER_REGION_66", event = EventType.EVENT_ENTER_REGION, source = "", condition = "condition_EVENT_ENTER_REGION_66", action = "action_EVENT_ENTER_REGION_66" },
	{ name = "ENTER_REGION_67", event = EventType.EVENT_ENTER_REGION, source = "", condition = "condition_EVENT_ENTER_REGION_67", action = "action_EVENT_ENTER_REGION_67" }
}

 
variables = {
	{ name = "spirit", value = 0, persistent = false }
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

 
 
 
 
 

 
function condition_EVENT_ENTER_REGION_66(context, evt)
	if evt.param1 ~= 66 then return false end
	
	 
	if ScriptLib.GetGroupVariableValue(context, "spirit") ~= 0 then
			return false
	end
	
	 
	if ScriptLib.GetRegionEntityCount(context, { region_eid = evt.source_eid, entity_type = EntityType.AVATAR }) < 1 then
		return false
	end
	
	return true
end

 
function action_EVENT_ENTER_REGION_66(context, evt)
	 
	if 0 ~= ScriptLib.SetPlatformRouteId(context, 441, 3007080) then
	  return -1
	end
	
	 
	if 0 ~= ScriptLib.SetGroupVariableValue(context, "spirit", 1) then
	  return -1
	end
	
	return 0
end

 
function condition_EVENT_ENTER_REGION_67(context, evt)
	if evt.param1 ~= 67 then return false end
	
	 
	if ScriptLib.GetGroupVariableValue(context, "spirit") ~= 1 then
			return false
	end
	
	 
	if ScriptLib.GetRegionEntityCount(context, { region_eid = evt.source_eid, entity_type = EntityType.AVATAR }) < 1 then
		return false
	end
	
	return true
end

 
function action_EVENT_ENTER_REGION_67(context, evt)
	 
	if 0 ~= ScriptLib.SetPlatformRouteId(context, 441, 3007081) then
	  return -1
	end
	
	 
	if 0 ~= ScriptLib.SetGroupVariableValue(context, "spirit", 2) then
	  return -1
	end
	
	return 0
end
