 
 
 
 
 

 
monsters = {
	{ config_id = 290, monster_id = 20020101, pos = { x = 1833.0, y = 246.7, z = -594.5 }, rot = { x = 0.0, y = 0.0, z = 0.0 }, level = 6, drop_id = 303122, isElite = true }
}

 
npcs = {
}

 
gadgets = {
	{ config_id = 1384, gadget_id = 70620001, pos = { x = 1859.2, y = 258.3, z = -575.7 }, rot = { x = 0.0, y = 134.2, z = 0.0 }, level = 1 }
}

 
regions = {
	{ config_id = 129, shape = RegionShape.SPHERE, radius = 5, pos = { x = 1833.2, y = 246.6, z = -596.2 } },
	{ config_id = 153, shape = RegionShape.SPHERE, radius = 42.4, pos = { x = 1858.0, y = 258.3, z = -575.1 } }
}

 
triggers = {
	{ name = "ANY_MONSTER_DIE_129", event = EventType.EVENT_ANY_MONSTER_DIE, source = "", condition = "condition_EVENT_ANY_MONSTER_DIE_129", action = "action_EVENT_ANY_MONSTER_DIE_129", tlog_tag = "酒庄_114_酒庄女神像_挑战成功" },
	{ name = "ENTER_REGION_153", event = EventType.EVENT_ENTER_REGION, source = "", condition = "condition_EVENT_ENTER_REGION_153", action = "action_EVENT_ENTER_REGION_153" }
}

 
variables = {
	{ name = "isoff", value = 0, persistent = true }
}

 
 
 
 
 

 
init_config = {
	suite = 1,
	rand_suite = true,
	npcs = { }
}

 
 
 
 
 

suites = {
	{
		 
		 
		monsters = { 290 },
		gadgets = { 1384 },
		regions = { 129, 153 },
		triggers = { "ANY_MONSTER_DIE_129", "ENTER_REGION_153" },
		rand_weight = 100
	}
}

 
 
 
 
 

 
function condition_EVENT_ANY_MONSTER_DIE_129(context, evt)
	 
	if ScriptLib.GetGroupMonsterCount(context) ~= 0 then
		return false
	end
	
	return true
end

 
function action_EVENT_ANY_MONSTER_DIE_129(context, evt)
		 
		if 0 ~= ScriptLib.KillGroupEntity(context, { group_id = 133002114, kill_policy = GroupKillPolicy.GROUP_KILL_ALL }) then
			return -1
		end
		
	
	 
		local pos = {x=1859, y=264, z=-575}
	    if 0 ~= ScriptLib.BeginCameraSceneLook(context, { look_pos = pos, duration = 3, is_force = true, is_broadcast = false }) then
					return -1
				end 
	
	 
	if 0 ~= ScriptLib.ShowReminder(context, 1025) then
		return -1
	end
	
	 
	if 0 ~= ScriptLib.SetGroupVariableValue(context, "isoff", 1) then
	  return -1
	end
	
	return 0
end

 
function condition_EVENT_ENTER_REGION_153(context, evt)
	if evt.param1 ~= 153 then return false end
	
	 
	if ScriptLib.GetRegionEntityCount(context, { region_eid = evt.source_eid, entity_type = EntityType.AVATAR }) < 1 then
		return false
	end
	
	 
	if ScriptLib.GetGroupVariableValue(context, "isoff") ~= 0 then
			return false
	end
	
	return true
end

 
function action_EVENT_ENTER_REGION_153(context, evt)
	 
	if 0 ~= ScriptLib.ShowReminder(context, 1003) then
		return -1
	end
	
	return 0
end
