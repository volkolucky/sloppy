 
 
 
 
 

 
monsters = {
}

 
npcs = {
}

 
gadgets = {
}

 
regions = {
	{ config_id = 69, shape = RegionShape.SPHERE, radius = 46.23, pos = { x = 2176.8, y = 210.6, z = -881.6 } },
	{ config_id = 70, shape = RegionShape.SPHERE, radius = 6.35, pos = { x = 2442.2, y = 199.9, z = -1169.8 } },
	{ config_id = 71, shape = RegionShape.SPHERE, radius = 10.51, pos = { x = 2421.9, y = 200.9, z = -1162.3 } }
}

 
triggers = {
	{ name = "ENTER_REGION_69", event = EventType.EVENT_ENTER_REGION, source = "", condition = "condition_EVENT_ENTER_REGION_69", action = "action_EVENT_ENTER_REGION_69" },
	{ name = "ENTER_REGION_70", event = EventType.EVENT_ENTER_REGION, source = "", condition = "condition_EVENT_ENTER_REGION_70", action = "action_EVENT_ENTER_REGION_70" },
	{ name = "ENTER_REGION_71", event = EventType.EVENT_ENTER_REGION, source = "", condition = "condition_EVENT_ENTER_REGION_71", action = "action_EVENT_ENTER_REGION_71" }
}

 
variables = {
	{ name = "is_TutorialOver", value = 0, persistent = true },
	{ name = "from_north", value = 0, persistent = false },
	{ name = "from_south", value = 0, persistent = false }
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
		regions = { 69, 70, 71 },
		triggers = { "ENTER_REGION_69", "ENTER_REGION_70", "ENTER_REGION_71" },
		rand_weight = 100
	}
}

 
 
 
 
 

 
function condition_EVENT_ENTER_REGION_69(context, evt)
	if evt.param1 ~= 69 then return false end
	
	 
	if ScriptLib.GetRegionEntityCount(context, { region_eid = evt.source_eid, entity_type = EntityType.AVATAR }) < 1 then
		return false
	end
	
	return true
end

 
function action_EVENT_ENTER_REGION_69(context, evt)
	 
	ScriptLib.SetGroupVariableValue(context, "is_TutorialOver", 1)
	
	return 0
end

 
function condition_EVENT_ENTER_REGION_70(context, evt)
	if evt.param1 ~= 70 then return false end
	
	 
	if ScriptLib.GetRegionEntityCount(context, { region_eid = evt.source_eid, entity_type = EntityType.AVATAR }) < 1 then
		return false
	end
	
	return true
end

 
function action_EVENT_ENTER_REGION_70(context, evt)
	 
	if 0 ~= ScriptLib.SetGroupVariableValue(context, "from_north", 1) then
	  return -1
	end
	
	return 0
end

 
function condition_EVENT_ENTER_REGION_71(context, evt)
	if evt.param1 ~= 71 then return false end
	
	 
	if ScriptLib.GetRegionEntityCount(context, { region_eid = evt.source_eid, entity_type = EntityType.AVATAR }) < 1 then
		return false
	end
	
	return true
end

 
function action_EVENT_ENTER_REGION_71(context, evt)
	 
	math.randomseed(os.time())
	local n = math.random(1,3)
	local c_tutorialover = ScriptLib.GetGroupVariableValue(context, "is_TutorialOver")
	
	local c_direction = ScriptLib.GetGroupVariableValue(context, "from_north")
	
	if c_tutorialover ~= 0 then
	 
	if c_direction ~= 0 then
		 
	
		if 0 ~= ScriptLib.RefreshGroup(context, { group_id = 133003087, suite = n }) then
			return -1
		end
	
	end
	end
	return 0
end
