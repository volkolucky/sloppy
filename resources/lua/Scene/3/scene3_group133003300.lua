 
 
 
 
 

 
monsters = {
	{ config_id = 980, monster_id = 20011001, pos = { x = 2405.9, y = 208.4, z = -1184.1 }, rot = { x = 0.0, y = 102.3, z = 0.0 }, level = 0, drop_id = 303041, disableWander = true },
	{ config_id = 981, monster_id = 20011001, pos = { x = 2408.4, y = 208.7, z = -1190.2 }, rot = { x = 0.0, y = 40.1, z = 0.0 }, level = 0, drop_id = 303041, disableWander = true },
	{ config_id = 982, monster_id = 20011001, pos = { x = 2413.5, y = 208.2, z = -1188.7 }, rot = { x = 0.0, y = 285.6, z = 0.0 }, level = 0, drop_id = 303041, disableWander = true },
	{ config_id = 983, monster_id = 20011001, pos = { x = 2412.2, y = 208.1, z = -1182.8 }, rot = { x = 0.0, y = 192.3, z = 0.0 }, level = 0, drop_id = 303041, disableWander = true }
}

 
npcs = {
}

 
gadgets = {
	{ config_id = 3206, gadget_id = 70210021, pos = { x = 2410.2, y = 208.4, z = -1186.5 }, rot = { x = 347.5, y = 123.0, z = 358.3 }, level = 1, chest_drop_id = 403220, isOneoff = true },
	{ config_id = 3207, gadget_id = 70500000, pos = { x = 2407.6, y = 208.4, z = -1184.6 }, rot = { x = 0.0, y = 178.6, z = 0.0 }, level = 1, point_type = 3007, isOneoff = true },
	{ config_id = 3208, gadget_id = 70500000, pos = { x = 2408.7, y = 208.6, z = -1188.9 }, rot = { x = 0.0, y = 103.9, z = 0.0 }, level = 1, point_type = 3007, isOneoff = true },
	{ config_id = 3209, gadget_id = 70500000, pos = { x = 2412.4, y = 208.3, z = -1188.0 }, rot = { x = 0.0, y = 24.2, z = 0.0 }, level = 1, point_type = 3007, isOneoff = true },
	{ config_id = 3210, gadget_id = 70500000, pos = { x = 2411.5, y = 208.3, z = -1184.2 }, rot = { x = 0.0, y = 299.3, z = 0.0 }, level = 1, point_type = 3007, isOneoff = true }
}

 
regions = {
	{ config_id = 218, shape = RegionShape.SPHERE, radius = 1.5, pos = { x = 2408.9, y = 208.3, z = -1185.6 } },
	{ config_id = 219, shape = RegionShape.SPHERE, radius = 1.5, pos = { x = 2411.8, y = 208.3, z = -1184.3 } },
	{ config_id = 220, shape = RegionShape.SPHERE, radius = 1.5, pos = { x = 2409.4, y = 208.5, z = -1187.7 } },
	{ config_id = 221, shape = RegionShape.SPHERE, radius = 1.5, pos = { x = 2410.6, y = 208.5, z = -1186.4 } },
	{ config_id = 222, shape = RegionShape.SPHERE, radius = 5, pos = { x = 2410.3, y = 208.4, z = -1186.3 } },
	{ config_id = 378, shape = RegionShape.SPHERE, radius = 5, pos = { x = 2416.1, y = 207.0, z = -1177.7 } }
}

 
triggers = {
	{ name = "GATHER_218", event = EventType.EVENT_GATHER, source = "3207", condition = "", action = "action_EVENT_GATHER_218" },
	{ name = "GATHER_219", event = EventType.EVENT_GATHER, source = "3208", condition = "", action = "action_EVENT_GATHER_219" },
	{ name = "GATHER_220", event = EventType.EVENT_GATHER, source = "3209", condition = "", action = "action_EVENT_GATHER_220" },
	{ name = "GATHER_221", event = EventType.EVENT_GATHER, source = "3210", condition = "", action = "action_EVENT_GATHER_221" },
	{ name = "ANY_MONSTER_DIE_222", event = EventType.EVENT_ANY_MONSTER_DIE, source = "", condition = "condition_EVENT_ANY_MONSTER_DIE_222", action = "action_EVENT_ANY_MONSTER_DIE_222", trigger_count = 0 },
	{ name = "CLIENT_EXECUTE_378", event = EventType.EVENT_CLIENT_EXECUTE, source = "ChestStateChange", condition = "", action = "action_EVENT_CLIENT_EXECUTE_378", trigger_count = 0 }
}

 
variables = {
	{ name = "v980", value = 0, persistent = true },
	{ name = "v981", value = 0, persistent = true },
	{ name = "v982", value = 0, persistent = true },
	{ name = "v983", value = 0, persistent = true }
}

 
 
 
 
 

 
init_config = {
	suite = 1,
	rand_suite = true,
	npcs = { }
}

 
 
 
 
 

suites = {
	{
		 
		 
		monsters = { },
		gadgets = { 3207, 3208, 3209, 3210 },
		regions = { 218, 219, 220, 221, 222, 378 },
		triggers = { "GATHER_218", "GATHER_219", "GATHER_220", "GATHER_221", "ANY_MONSTER_DIE_222", "CLIENT_EXECUTE_378" },
		rand_weight = 100
	}
}

 
 
 
 
 

 

 
function action_EVENT_GATHER_218(context, evt)
	 
	if 0 ~= ScriptLib.CreateMonster(context, { config_id = 980, delay_time = 0 }) then
	  return -1
	end
	
	return 0
end

 

 
function action_EVENT_GATHER_219(context, evt)
	 
	if 0 ~= ScriptLib.CreateMonster(context, { config_id = 981, delay_time = 0 }) then
	  return -1
	end
	
	return 0
end

 

 
function action_EVENT_GATHER_220(context, evt)
	 
	if 0 ~= ScriptLib.CreateMonster(context, { config_id = 982, delay_time = 0 }) then
	  return -1
	end
	
	return 0
end

 

 
function action_EVENT_GATHER_221(context, evt)
	 
	if 0 ~= ScriptLib.CreateMonster(context, { config_id = 983, delay_time = 0 }) then
	  return -1
	end
	
	return 0
end

 
function condition_EVENT_ANY_MONSTER_DIE_222(context, evt)
	if 980 == evt.param1 then
		 
	 
	  if 0 ~= ScriptLib.SetGroupVariableValue(context, "v980", 1) then
	    return -1
	  end
	
	end
	
	if 981 == evt.param1 then
		 
	 
	  if 0 ~= ScriptLib.SetGroupVariableValue(context, "v981", 1) then
	    return -1
	  end
	
	end
	
	if 982 == evt.param1 then
		 
	 
	  if 0 ~= ScriptLib.SetGroupVariableValue(context, "v982", 1) then
	    return -1
	  end
	
	end
	
	if 983 == evt.param1 then
		 
	 
	  if 0 ~= ScriptLib.SetGroupVariableValue(context, "v983", 1) then
	    return -1
	  end
	
	end
	
	 
	if ScriptLib.GetGroupVariableValue(context, "v980") + ScriptLib.GetGroupVariableValue(context, "v981") + ScriptLib.GetGroupVariableValue(context, "v982") + ScriptLib.GetGroupVariableValue(context, "v983") == 4  then
	  
	return true
	
	end
	
	
	
	return false
end

 
function action_EVENT_ANY_MONSTER_DIE_222(context, evt)
	 
	if 0 ~= ScriptLib.CreateGadget(context, { config_id = 3206 }) then
		return -1
	end
	
	 
		local pos = {x=2410, y=208, z=-1186}
	    if 0 ~= ScriptLib.BeginCameraSceneLook(context, { look_pos = pos, duration = 2, is_force = true, is_broadcast = false }) then
					return -1
				end 
	
	return 0
end

 

 
function action_EVENT_CLIENT_EXECUTE_378(context, evt)
	if evt.param1 == 0 then
		local this_chest = ScriptLib.GetGadgetConfigId(context, { gadget_eid = evt.source_eid })
		local this_group = ScriptLib.GetContextGroupId(context)
		ScriptLib.SetGroupGadgetStateByConfigId(context, this_group, this_chest, GadgetState.Default)
		return 0
	end
end
