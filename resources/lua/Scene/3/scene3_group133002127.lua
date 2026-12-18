 
 
 
 
 

 
monsters = {
}

 
npcs = {
}

 
gadgets = {
}

 
regions = {
	{ config_id = 143, shape = RegionShape.SPHERE, radius = 18.8, pos = { x = 1815.8, y = 234.8, z = -790.8 } },
	{ config_id = 144, shape = RegionShape.SPHERE, radius = 20.7, pos = { x = 1813.8, y = 235.0, z = -771.8 } }
}

 
triggers = {
	{ name = "ENTER_REGION_143", event = EventType.EVENT_ENTER_REGION, source = "", condition = "condition_EVENT_ENTER_REGION_143", action = "action_EVENT_ENTER_REGION_143" },
	{ name = "ENTER_REGION_144", event = EventType.EVENT_ENTER_REGION, source = "", condition = "condition_EVENT_ENTER_REGION_144", action = "action_EVENT_ENTER_REGION_144" }
}

 
variables = {
	{ name = "door1", value = 0, persistent = false }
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
		regions = { 143, 144 },
		triggers = { "ENTER_REGION_143", "ENTER_REGION_144" },
		rand_weight = 100
	}
}

 
 
 
 
 

 
function condition_EVENT_ENTER_REGION_143(context, evt)
	if evt.param1 ~= 143 then return false end
	
	 
	if ScriptLib.GetRegionEntityCount(context, { region_eid = evt.source_eid, entity_type = EntityType.AVATAR }) < 1 then
		return false
	end
	
	return true
end

 
function action_EVENT_ENTER_REGION_143(context, evt)
	 
	if 0 ~= ScriptLib.SetGroupVariableValue(context, "door1", 1) then
	  return -1
	end
	
	return 0
end

 
function condition_EVENT_ENTER_REGION_144(context, evt)
	if evt.param1 ~= 144 then return false end
	
	 
	if ScriptLib.GetRegionEntityCount(context, { region_eid = evt.source_eid, entity_type = EntityType.AVATAR }) < 1 then
		return false
	end
	
	 
	if ScriptLib.GetGroupVariableValue(context, "door1") ~= 1 then
			return false
	end
	
	return true
end

 
function action_EVENT_ENTER_REGION_144(context, evt)
	 
		if 0 ~= ScriptLib.RefreshGroup(context, { group_id = 133002086 }) then
			return -1
		end
	
	return 0
end
