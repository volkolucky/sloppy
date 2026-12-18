 
 
 
 
 

 
monsters = {
}

 
npcs = {
}

 
gadgets = {
}

 
regions = {
	{ config_id = 70, shape = RegionShape.CUBIC, size = { x = 81.3, y = 40.1, z = 5.2 }, pos = { x = 1733.8, y = 228.5, z = -599.3 } },
	{ config_id = 71, shape = RegionShape.CUBIC, size = { x = 75.0, y = 32.1, z = 8.3 }, pos = { x = 1731.6, y = 231.9, z = -616.9 } }
}

 
triggers = {
	{ name = "ENTER_REGION_70", event = EventType.EVENT_ENTER_REGION, source = "", condition = "condition_EVENT_ENTER_REGION_70", action = "action_EVENT_ENTER_REGION_70" },
	{ name = "ENTER_REGION_71", event = EventType.EVENT_ENTER_REGION, source = "", condition = "condition_EVENT_ENTER_REGION_71", action = "action_EVENT_ENTER_REGION_71", tlog_tag = "酒庄_76_酒庄后山通道_触发埋伏" }
}

 
variables = {
	{ name = "down", value = 0, persistent = false }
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
		regions = { 70, 71 },
		triggers = { "ENTER_REGION_70", "ENTER_REGION_71" },
		rand_weight = 100
	}
}

 
 
 
 
 

 
function condition_EVENT_ENTER_REGION_70(context, evt)
	if evt.param1 ~= 70 then return false end
	
	 
	if ScriptLib.GetRegionEntityCount(context, { region_eid = evt.source_eid, entity_type = EntityType.AVATAR }) < 1 then
		return false
	end
	
	return true
end

 
function action_EVENT_ENTER_REGION_70(context, evt)
	 
	if 0 ~= ScriptLib.SetGroupVariableValue(context, "down", 1) then
	  return -1
	end
	
	return 0
end

 
function condition_EVENT_ENTER_REGION_71(context, evt)
	if evt.param1 ~= 71 then return false end
	
	 
	if ScriptLib.GetRegionEntityCount(context, { region_eid = evt.source_eid, entity_type = EntityType.AVATAR }) < 1 then
		return false
	end
	
	 
	if ScriptLib.GetGroupVariableValue(context, "down") ~= 1 then
			return false
	end
	
	return true
end

 
function action_EVENT_ENTER_REGION_71(context, evt)
	local c_down = ScriptLib.GetGroupVariableValue(context, "down")
	math.randomseed(os.time())
	local n = math.random(1,6)
	
	if c_down == 1 then
	
	
	 
		if 0 ~= ScriptLib.RefreshGroup(context, { group_id = 133002077, suite = n }) then
			return -1
		end
	
	end
	if c_down == 0 then
	return -1
	end
	
	return 0
end
