 
 
 
 
 

 
monsters = {
	{ config_id = 22, monster_id = 22010101, pos = { x = 180.8, y = 60.6, z = -21.6 }, rot = { x = 0.0, y = 274.6, z = 0.0 }, level = 1, drop_id = 100020, disableWander = true, affix = { 1001, 1002 }, isElite = true },
	{ config_id = 23, monster_id = 21030101, pos = { x = 177.1, y = 60.7, z = -22.3 }, rot = { x = 0.0, y = 271.1, z = 0.0 }, level = 1, drop_id = 100020, disableWander = true },
	{ config_id = 24, monster_id = 20010601, pos = { x = 165.7, y = 60.8, z = -26.9 }, rot = { x = 0.0, y = 289.3, z = 0.0 }, level = 1, drop_id = 100020, disableWander = true },
	{ config_id = 25, monster_id = 20010701, pos = { x = 162.6, y = 60.4, z = -14.7 }, rot = { x = 0.0, y = 87.2, z = 0.0 }, level = 1, drop_id = 100020, disableWander = true }
}

 
npcs = {
}

 
gadgets = {
	{ config_id = 44, gadget_id = 70210052, pos = { x = 166.1, y = 81.5, z = -22.1 }, rot = { x = 0.0, y = 90.8, z = 0.0 }, level = 1, chest_drop_id = 403022, state = GadgetState.ChestLocked, type = GadgetType.GADGET_DUNGEON_PASS_CHEST },
	{ config_id = 48, gadget_id = 70350005, pos = { x = 185.1, y = 60.4, z = -22.0 }, rot = { x = 0.0, y = 90.0, z = 0.0 }, level = 1 },
	{ config_id = 57, gadget_id = 70220004, pos = { x = 172.9, y = 81.5, z = -20.6 }, rot = { x = 0.0, y = 161.0, z = 0.0 }, level = 15 },
	{ config_id = 58, gadget_id = 70220004, pos = { x = 179.7, y = 81.5, z = -31.0 }, rot = { x = 0.0, y = 8.8, z = 0.0 }, level = 15 },
	{ config_id = 59, gadget_id = 70220004, pos = { x = 180.7, y = 81.5, z = -7.0 }, rot = { x = 0.0, y = 258.3, z = 0.0 }, level = 15 },
	{ config_id = 60, gadget_id = 70220004, pos = { x = 160.6, y = 81.5, z = -35.9 }, rot = { x = 0.0, y = 283.2, z = 0.0 }, level = 15 },
	{ config_id = 61, gadget_id = 70220004, pos = { x = 174.3, y = 81.5, z = -36.8 }, rot = { x = 0.0, y = 350.7, z = 0.0 }, level = 15 },
	{ config_id = 62, gadget_id = 70220004, pos = { x = 167.7, y = 81.5, z = -7.4 }, rot = { x = 0.0, y = 266.7, z = 0.0 }, level = 15 },
	{ config_id = 71, gadget_id = 70220004, pos = { x = 163.1, y = 60.6, z = -19.3 }, rot = { x = 0.0, y = 339.0, z = 0.0 }, level = 15 },
	{ config_id = 72, gadget_id = 70220004, pos = { x = 172.2, y = 60.5, z = -32.9 }, rot = { x = 0.0, y = 207.9, z = 0.0 }, level = 15 },
	{ config_id = 73, gadget_id = 70220004, pos = { x = 178.7, y = 60.5, z = -12.5 }, rot = { x = 0.0, y = 304.8, z = 0.0 }, level = 15 },
	{ config_id = 74, gadget_id = 70210032, pos = { x = 175.8, y = 60.5, z = -34.4 }, rot = { x = 0.0, y = 317.4, z = 0.0 }, level = 1, chest_drop_id = 1400604, state = GadgetState.ChestLocked, type = GadgetType.GADGET_DUNGEON_SECRET_CHEST },
	{ config_id = 78, gadget_id = 70900201, pos = { x = 199.6, y = 62.4, z = -22.3 }, rot = { x = 0.0, y = 233.8, z = 0.0 }, level = 1 }
}

 
regions = {
	{ config_id = 33, shape = RegionShape.SPHERE, radius = 5, pos = { x = 169.2, y = 60.5, z = -22.6 } },
	{ config_id = 37, shape = RegionShape.SPHERE, radius = 5, pos = { x = 200.1, y = 81.3, z = -22.5 } },
	{ config_id = 38, shape = RegionShape.SPHERE, radius = 5, pos = { x = 165.6, y = 60.5, z = -22.7 } },
	{ config_id = 39, shape = RegionShape.SPHERE, radius = 5, pos = { x = 167.0, y = 60.4, z = -25.2 } },
	{ config_id = 40, shape = RegionShape.SPHERE, radius = 5, pos = { x = 166.2, y = 60.5, z = -21.0 } },
	{ config_id = 41, shape = RegionShape.SPHERE, radius = 5, pos = { x = 166.7, y = 60.5, z = -21.9 } },
	{ config_id = 42, shape = RegionShape.SPHERE, radius = 5, pos = { x = 167.1, y = 60.4, z = -23.5 } }
}

 
triggers = {
	{ name = "ANY_MONSTER_DIE_33", event = EventType.EVENT_ANY_MONSTER_DIE, source = "", condition = "condition_EVENT_ANY_MONSTER_DIE_33", action = "action_EVENT_ANY_MONSTER_DIE_33" },
	{ name = "ENTER_REGION_37", event = EventType.EVENT_ENTER_REGION, source = "", condition = "condition_EVENT_ENTER_REGION_37", action = "action_EVENT_ENTER_REGION_37" },
	{ name = "ANY_MONSTER_DIE_38", event = EventType.EVENT_ANY_MONSTER_DIE, source = "", condition = "condition_EVENT_ANY_MONSTER_DIE_38", action = "action_EVENT_ANY_MONSTER_DIE_38" },
	{ name = "ANY_MONSTER_DIE_39", event = EventType.EVENT_ANY_MONSTER_DIE, source = "", condition = "condition_EVENT_ANY_MONSTER_DIE_39", action = "action_EVENT_ANY_MONSTER_DIE_39" },
	{ name = "ANY_MONSTER_DIE_40", event = EventType.EVENT_ANY_MONSTER_DIE, source = "", condition = "condition_EVENT_ANY_MONSTER_DIE_40", action = "action_EVENT_ANY_MONSTER_DIE_40" },
	{ name = "VARIABLE_CHANGE_41", event = EventType.EVENT_VARIABLE_CHANGE, source = "", condition = "condition_EVENT_VARIABLE_CHANGE_41", action = "action_EVENT_VARIABLE_CHANGE_41" },
	{ name = "ANY_MONSTER_LIVE_42", event = EventType.EVENT_ANY_MONSTER_LIVE, source = "", condition = "condition_EVENT_ANY_MONSTER_LIVE_42", action = "action_EVENT_ANY_MONSTER_LIVE_42" }
}

 
variables = {
	{ name = "key", value = 0, persistent = false }
}

 
 
 
 
 

 
init_config = {
	suite = 1,
	rand_suite = true,
	npcs = { }
}

 
 
 
 
 

suites = {
	{
		 
		 
		monsters = { 23, 24, 25 },
		gadgets = { 44, 48, 57, 58, 59, 60, 61, 62, 71, 72, 73, 74 },
		regions = { 33, 37, 38, 39, 40, 41, 42 },
		triggers = { "ANY_MONSTER_DIE_33", "ENTER_REGION_37", "ANY_MONSTER_DIE_38", "ANY_MONSTER_DIE_39", "ANY_MONSTER_DIE_40", "VARIABLE_CHANGE_41", "ANY_MONSTER_LIVE_42" },
		rand_weight = 100
	}
}

 
 
 
 
 

 
function condition_EVENT_ANY_MONSTER_DIE_33(context, evt)
	 
	if evt.param1 ~= 22 then
	    return false
	 end
	  
	
	return true
end

 
function action_EVENT_ANY_MONSTER_DIE_33(context, evt)
	 
	if 0 ~= ScriptLib.SetGadgetStateByConfigId(context, 48, GadgetState.GearStart) then
			return -1
		end 
	
	 
		local pos = {x=184, y=64, z=-22}
	    if 0 ~= ScriptLib.BeginCameraSceneLook(context, { look_pos = pos, duration = 2, is_force = true, is_broadcast = false }) then
					return -1
				end 
	
	 
	if 0 ~= ScriptLib.SetGadgetStateByConfigId(context, 74, GadgetState.Default) then
			return -1
		end 
	
	 
	if 0 ~= ScriptLib.SetGadgetStateByConfigId(context, 44, GadgetState.Default) then
			return -1
		end 
	
	 
	if 0 ~= ScriptLib.CreateGadget(context, { config_id = 78 }) then
		return -1
	end
	
	 
	if 0 ~= ScriptLib.UnlockForce(context, 3) then
		return -1
	end
	
	 
	if 0 ~= ScriptLib.AddQuestProgress(context, "DragonTear") then
	  return -1
	end
	
	return 0
end

 
function condition_EVENT_ENTER_REGION_37(context, evt)
	if evt.param1 ~= 37 then return false end
	
	 
	if ScriptLib.GetRegionEntityCount(context, { region_eid = evt.source_eid, entity_type = EntityType.AVATAR }) < 1 then
		return false
	end
	
	return true
end

 
function action_EVENT_ENTER_REGION_37(context, evt)
	 
		local pos = {x=169, y=82, z=-22}
	    if 0 ~= ScriptLib.BeginCameraSceneLook(context, { look_pos = pos, duration = 2, is_force = true, is_broadcast = false }) then
					return -1
				end 
	
	return 0
end

 
function condition_EVENT_ANY_MONSTER_DIE_38(context, evt)
	 
	if evt.param1 ~= 23 then
	    return false
	 end
	  
	
	return true
end

 
function action_EVENT_ANY_MONSTER_DIE_38(context, evt)
	 
	if 0 ~= ScriptLib.ChangeGroupVariableValue(context, "key", 1) then
	  return -1
	end
	
	return 0
end

 
function condition_EVENT_ANY_MONSTER_DIE_39(context, evt)
	 
	if evt.param1 ~= 24 then
	    return false
	 end
	  
	
	return true
end

 
function action_EVENT_ANY_MONSTER_DIE_39(context, evt)
	 
	if 0 ~= ScriptLib.ChangeGroupVariableValue(context, "key", 1) then
	  return -1
	end
	
	return 0
end

 
function condition_EVENT_ANY_MONSTER_DIE_40(context, evt)
	 
	if evt.param1 ~= 25 then
	    return false
	 end
	  
	
	return true
end

 
function action_EVENT_ANY_MONSTER_DIE_40(context, evt)
	 
	if 0 ~= ScriptLib.ChangeGroupVariableValue(context, "key", 1) then
	  return -1
	end
	
	return 0
end

 
function condition_EVENT_VARIABLE_CHANGE_41(context, evt)
	 
	if ScriptLib.GetGroupVariableValue(context, "key") ~= 3 then
			return false
	end
	
	return true
end

 
function action_EVENT_VARIABLE_CHANGE_41(context, evt)
	 
	if 0 ~= ScriptLib.CreateMonster(context, { config_id = 22, delay_time = 2 }) then
	  return -1
	end
	
	return 0
end

 
function condition_EVENT_ANY_MONSTER_LIVE_42(context, evt)
	if 22 ~= evt.param1 then
		return false
	end
	
	return true
end

 
function action_EVENT_ANY_MONSTER_LIVE_42(context, evt)
	 
		local pos = {x=180, y=60, z=-21}
	    if 0 ~= ScriptLib.BeginCameraSceneLook(context, { look_pos = pos, duration = 2, is_force = true, is_broadcast = false }) then
					return -1
				end 
	
	return 0
end
