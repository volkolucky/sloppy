 
 
 
 
 

 
monsters = {
	{ config_id = 424, monster_id = 28020301, pos = { x = 1775.4, y = 216.8, z = -362.8 }, rot = { x = 0.0, y = 0.0, z = 0.0 }, level = 0, ban_excel_drop = true },
	{ config_id = 425, monster_id = 28020301, pos = { x = 1769.7, y = 216.4, z = -349.6 }, rot = { x = 0.0, y = 0.0, z = 0.0 }, level = 0, ban_excel_drop = true },
	{ config_id = 426, monster_id = 28020301, pos = { x = 1810.1, y = 216.4, z = -360.3 }, rot = { x = 0.0, y = 0.0, z = 0.0 }, level = 0, ban_excel_drop = true },
	{ config_id = 427, monster_id = 28020301, pos = { x = 1798.2, y = 212.2, z = -337.3 }, rot = { x = 0.0, y = 0.0, z = 0.0 }, level = 0, ban_excel_drop = true },
	{ config_id = 428, monster_id = 28020301, pos = { x = 1801.8, y = 218.2, z = -372.0 }, rot = { x = 0.0, y = 0.0, z = 0.0 }, level = 0, ban_excel_drop = true },
	{ config_id = 429, monster_id = 28020301, pos = { x = 1769.6, y = 210.9, z = -331.4 }, rot = { x = 0.0, y = 0.0, z = 0.0 }, level = 0, ban_excel_drop = true },
	{ config_id = 430, monster_id = 28020301, pos = { x = 1759.2, y = 216.2, z = -358.5 }, rot = { x = 0.0, y = 274.3, z = 0.0 }, level = 0, ban_excel_drop = true },
	{ config_id = 431, monster_id = 28020301, pos = { x = 1770.7, y = 213.0, z = -340.7 }, rot = { x = 0.0, y = 0.0, z = 0.0 }, level = 0, ban_excel_drop = true },
	{ config_id = 432, monster_id = 28020301, pos = { x = 1800.5, y = 216.2, z = -358.0 }, rot = { x = 0.0, y = 0.0, z = 0.0 }, level = 0, ban_excel_drop = true }
}

 
npcs = {
}

 
gadgets = {
}

 
regions = {
	{ config_id = 151, shape = RegionShape.SPHERE, radius = 5, pos = { x = 1779.6, y = 220.0, z = -378.8 } },
	{ config_id = 152, shape = RegionShape.SPHERE, radius = 5, pos = { x = 1780.1, y = 219.8, z = -378.5 } },
	{ config_id = 249, shape = RegionShape.SPHERE, radius = 5, pos = { x = 1796.2, y = 218.2, z = -377.4 } }
}

 
triggers = {
	{ name = "CHALLENGE_SUCCESS_151", event = EventType.EVENT_CHALLENGE_SUCCESS, source = "142", condition = "", action = "action_EVENT_CHALLENGE_SUCCESS_151", trigger_count = 0, tlog_tag = "酒庄_225_驱赶野猪_成功" },
	{ name = "CHALLENGE_FAIL_152", event = EventType.EVENT_CHALLENGE_FAIL, source = "142", condition = "", action = "action_EVENT_CHALLENGE_FAIL_152", trigger_count = 0, tlog_tag = "酒庄_225_驱赶野猪_失败" },
	{ name = "ANY_MONSTER_LIVE_249", event = EventType.EVENT_ANY_MONSTER_LIVE, source = "", condition = "condition_EVENT_ANY_MONSTER_LIVE_249", action = "action_EVENT_ANY_MONSTER_LIVE_249", tlog_tag = "酒庄_225_驱赶野猪_触发" }
}

 
variables = {
}

 
 
 
 
 

 
init_config = {
	suite = 2,
	rand_suite = false,
	npcs = { }
}

 
 
 
 
 

suites = {
	{
		 
		 
		monsters = { 424, 425, 426, 427, 428, 429, 430, 431, 432 },
		gadgets = { },
		regions = { 151, 152, 249 },
		triggers = { "CHALLENGE_SUCCESS_151", "CHALLENGE_FAIL_152", "ANY_MONSTER_LIVE_249" },
		rand_weight = 100
	},
	{
		 
		 
		monsters = { },
		gadgets = { },
		regions = { },
		triggers = { },
		rand_weight = 100
	}
}

 
 
 
 
 

 

 
function action_EVENT_CHALLENGE_SUCCESS_151(context, evt)
		 
		if 0 ~= ScriptLib.RefreshGroup(context, { group_id = 133002143, suite = 2 }) then
			return -1
		end
	
		 
		if 0 ~= ScriptLib.RefreshGroup(context, { group_id = 133002225, suite = 2 }) then
			return -1
		end
	
	 
	if 0 ~= ScriptLib.AddQuestProgress(context, "133002225") then
	  return -1
	end
	
	return 0
end

 

 
function action_EVENT_CHALLENGE_FAIL_152(context, evt)
		 
		if 0 ~= ScriptLib.RefreshGroup(context, { group_id = 133002225, suite = 2 }) then
			return -1
		end
	
	 
	if 0 ~= ScriptLib.SetGroupGadgetStateByConfigId(context, 133002142, 1401, GadgetState.Default) then
			return -1
		end 
	
	 
	if 0 ~= ScriptLib.AddQuestProgress(context, "133002226") then
	  return -1
	end
	
	return 0
end

 
function condition_EVENT_ANY_MONSTER_LIVE_249(context, evt)
	if 424 ~= evt.param1 then
		return false
	end
	
	return true
end

 
function action_EVENT_ANY_MONSTER_LIVE_249(context, evt)
	 
		local pos = {x=1784, y=217, z=-358}
	    if 0 ~= ScriptLib.BeginCameraSceneLook(context, { look_pos = pos, duration = 3, is_force = true, is_broadcast = false }) then
					return -1
				end 
	
	 
	if 0 ~= ScriptLib.ActiveChallenge(context, 142, 124, 120, 133002225, 6, 0) then
		return -1
	end
	
	return 0
end
