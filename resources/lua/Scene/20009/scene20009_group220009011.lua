 
 
 
 
 

 
monsters = {
}

 
npcs = {
}

 
gadgets = {
	{ config_id = 264, gadget_id = 70900007, pos = { x = -127.5, y = -12.3, z = 105.5 }, rot = { x = 0.0, y = 0.0, z = 0.0 }, level = 1 },
	{ config_id = 265, gadget_id = 70900201, pos = { x = -127.4, y = -10.7, z = 105.6 }, rot = { x = 0.0, y = 273.8, z = 0.0 }, level = 1 }
}

 
regions = {
	{ config_id = 47, shape = RegionShape.SPHERE, radius = 3.6, pos = { x = -128.0, y = -12.3, z = 105.0 } },
	{ config_id = 48, shape = RegionShape.SPHERE, radius = 5, pos = { x = -110.5, y = -12.5, z = 125.7 } },
	{ config_id = 55, shape = RegionShape.SPHERE, radius = 5, pos = { x = -128.2, y = -12.3, z = 106.3 } },
	{ config_id = 57, shape = RegionShape.SPHERE, radius = 5, pos = { x = -128.4, y = -12.4, z = 103.1 } }
}

 
triggers = {
	{ name = "GADGET_STATE_CHANGE_47", event = EventType.EVENT_GADGET_STATE_CHANGE, source = "", condition = "condition_EVENT_GADGET_STATE_CHANGE_47", action = "action_EVENT_GADGET_STATE_CHANGE_47" },
	{ name = "ENTER_REGION_48", event = EventType.EVENT_ENTER_REGION, source = "", condition = "condition_EVENT_ENTER_REGION_48", action = "action_EVENT_ENTER_REGION_48" },
	{ name = "ENTER_REGION_55", event = EventType.EVENT_ENTER_REGION, source = "", condition = "condition_EVENT_ENTER_REGION_55", action = "action_EVENT_ENTER_REGION_55" },
	{ name = "ENTER_REGION_57", event = EventType.EVENT_ENTER_REGION, source = "", condition = "condition_EVENT_ENTER_REGION_57", action = "action_EVENT_ENTER_REGION_57", trigger_count = 0 }
}

 
variables = {
	{ name = "isoff", value = 0, persistent = true },
	{ name = "windon1", value = 0, persistent = true },
	{ name = "windon2", value = 0, persistent = true }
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
		regions = { 47, 48, 55, 57 },
		triggers = { "GADGET_STATE_CHANGE_47", "ENTER_REGION_48", "ENTER_REGION_55", "ENTER_REGION_57" },
		rand_weight = 100
	}
}

 
 
 
 
 

 
function condition_EVENT_GADGET_STATE_CHANGE_47(context, evt)
	if 264 ~= evt.param2 or GadgetState.GearStart ~= evt.param1 then
		return false
	end
	
	return true
end

 
function action_EVENT_GADGET_STATE_CHANGE_47(context, evt)
	 
	if 0 ~= ScriptLib.SetGroupVariableValue(context, "isoff", 1) then
	  return -1
	end
	
	 
	if 0 ~= ScriptLib.SetGroupVariableValue(context, "windon1", 1) then
	  return -1
	end
	
	 
	if 0 ~= ScriptLib.UnlockForce(context, 8) then
		return -1
	end
	
	 
	if 0 ~= ScriptLib.UnlockForce(context, 9) then
		return -1
	end
	
	 
	if 0 ~= ScriptLib.UnlockForce(context, 10) then
		return -1
	end
	
	 
	if 0 ~= ScriptLib.UnlockForce(context, 11) then
		return -1
	end
	
	 
	if 0 ~= ScriptLib.UnlockForce(context, 12) then
		return -1
	end
	
	 
	if 0 ~= ScriptLib.UnlockForce(context, 13) then
		return -1
	end
	
	 
	if 0 ~= ScriptLib.UnlockForce(context, 14) then
		return -1
	end
	
	 
	if 0 ~= ScriptLib.UnlockForce(context, 15) then
		return -1
	end
	
	 
	if 0 ~= ScriptLib.UnlockForce(context, 17) then
		return -1
	end
	
	 
	if 0 ~= ScriptLib.UnlockForce(context, 18) then
		return -1
	end
	
	 
	if 0 ~= ScriptLib.UnlockForce(context, 19) then
		return -1
	end
	
	 
	if 0 ~= ScriptLib.UnlockForce(context, 20) then
		return -1
	end
	
	 
	if 0 ~= ScriptLib.UnlockForce(context, 21) then
		return -1
	end
	
		 
		if 0 ~= ScriptLib.KillGroupEntity(context, { group_id = 220009011, monsters = {}, gadgets = {265} }) then
			return -1
		end
	
	
	if ScriptLib.GetGroupVariableValue(context, "windon1") + ScriptLib.GetGroupVariableValue(context, "windon2") > 1 then
	
	 
	if 0 ~= ScriptLib.AddQuestProgress(context, "220009011") then
	  return -1
	end
	
	end
	
	
	
	
	return 0
end

 
function condition_EVENT_ENTER_REGION_48(context, evt)
	if evt.param1 ~= 48 then return false end
	
	 
	if ScriptLib.GetRegionEntityCount(context, { region_eid = evt.source_eid, entity_type = EntityType.AVATAR }) < 1 then
		return false
	end
	
	return true
end

 
function action_EVENT_ENTER_REGION_48(context, evt)
	 
	if 0 ~= ScriptLib.CreateGadget(context, { config_id = 264 }) then
		return -1
	end
	
	return 0
end

 
function condition_EVENT_ENTER_REGION_55(context, evt)
	if evt.param1 ~= 55 then return false end
	
	 
	if ScriptLib.GetRegionEntityCount(context, { region_eid = evt.source_eid, entity_type = EntityType.AVATAR }) < 1 then
		return false
	end
	
	 
	if ScriptLib.GetGroupVariableValue(context, "isoff") ~= 0 then
			return false
	end
	
	return true
end

 
function action_EVENT_ENTER_REGION_55(context, evt)
	 
	if 0 ~= ScriptLib.ShowReminder(context, 1031001) then
		return -1
	end
	
	 
	if 0 ~= ScriptLib.CreateGadget(context, { config_id = 265 }) then
		return -1
	end
	
	return 0
end

 
function condition_EVENT_ENTER_REGION_57(context, evt)
	if evt.param1 ~= 57 then return false end
	
	 
	if ScriptLib.GetRegionEntityCount(context, { region_eid = evt.source_eid, entity_type = EntityType.AVATAR }) < 1 then
		return false
	end
	
	return true
end

 
function action_EVENT_ENTER_REGION_57(context, evt)
	
	
	 
	if 0 ~= ScriptLib.SetGroupVariableValue(context, "windon2", 1) then
	  return -1
	end
	
	if ScriptLib.GetGroupVariableValue(context, "windon1") + ScriptLib.GetGroupVariableValue(context, "windon2") >1 then
	
	 
	if 0 ~= ScriptLib.AddQuestProgress(context, "220009011") then
	  return -1
	end
	
	end
	
	return 0
end
