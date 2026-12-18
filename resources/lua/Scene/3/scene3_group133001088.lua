 
 
 
 
 

 
monsters = {
}

 
npcs = {
}

 
gadgets = {
	{ config_id = 1715, gadget_id = 70800004, pos = { x = 1374.3, y = 235.5, z = -1569.1 }, rot = { x = 0.0, y = 71.9, z = 0.0 }, level = 1 },
	{ config_id = 1775, gadget_id = 70800008, pos = { x = 1374.3, y = 235.1, z = -1569.1 }, rot = { x = 0.0, y = 169.1, z = 0.0 }, level = 1 },
	{ config_id = 1776, gadget_id = 70800009, pos = { x = 1374.3, y = 235.0, z = -1569.1 }, rot = { x = 0.0, y = 55.5, z = 0.0 }, level = 1 }
}

 
regions = {
	{ config_id = 387, shape = RegionShape.SPHERE, radius = 5, pos = { x = 1373.1, y = 235.3, z = -1565.7 } },
	{ config_id = 388, shape = RegionShape.SPHERE, radius = 5, pos = { x = 1374.6, y = 235.8, z = -1567.9 } },
	{ config_id = 389, shape = RegionShape.SPHERE, radius = 5, pos = { x = 1374.5, y = 235.8, z = -1568.2 } },
	{ config_id = 390, shape = RegionShape.SPHERE, radius = 5, pos = { x = 1374.9, y = 235.7, z = -1567.9 } },
	{ config_id = 391, shape = RegionShape.SPHERE, radius = 5, pos = { x = 1373.3, y = 235.6, z = -1567.0 } }
}

 
triggers = {
	{ name = "ANY_GADGET_DIE_387", event = EventType.EVENT_ANY_GADGET_DIE, source = "", condition = "condition_EVENT_ANY_GADGET_DIE_387", action = "action_EVENT_ANY_GADGET_DIE_387" },
	{ name = "ANY_GADGET_DIE_388", event = EventType.EVENT_ANY_GADGET_DIE, source = "", condition = "condition_EVENT_ANY_GADGET_DIE_388", action = "action_EVENT_ANY_GADGET_DIE_388" },
	{ name = "ANY_GADGET_DIE_389", event = EventType.EVENT_ANY_GADGET_DIE, source = "", condition = "condition_EVENT_ANY_GADGET_DIE_389", action = "action_EVENT_ANY_GADGET_DIE_389" },
	{ name = "VARIABLE_CHANGE_390", event = EventType.EVENT_VARIABLE_CHANGE, source = "", condition = "condition_EVENT_VARIABLE_CHANGE_390", action = "action_EVENT_VARIABLE_CHANGE_390" },
	{ name = "TIMER_EVENT_391", event = EventType.EVENT_TIMER_EVENT, source = "questfinish", condition = "", action = "action_EVENT_TIMER_EVENT_391", trigger_count = 0 }
}

 
variables = {
	{ name = "Key", value = 0, persistent = false }
}

 
 
 
 
 

 
init_config = {
	suite = 1,
	rand_suite = true,
	npcs = { }
}

 
 
 
 
 

suites = {
	{
		 
		 
		monsters = { },
		gadgets = { 1715, 1775, 1776 },
		regions = { 387, 388, 389, 390, 391 },
		triggers = { "ANY_GADGET_DIE_387", "ANY_GADGET_DIE_388", "ANY_GADGET_DIE_389", "VARIABLE_CHANGE_390", "TIMER_EVENT_391" },
		rand_weight = 100
	}
}

 
 
 
 
 

 
function condition_EVENT_ANY_GADGET_DIE_387(context, evt)
	if 1715 ~= evt.param1 then
		return false
	end
	
	return true
end

 
function action_EVENT_ANY_GADGET_DIE_387(context, evt)
	 
	if 0 ~= ScriptLib.ChangeGroupVariableValue(context, "Key", 1) then
	  return -1
	end
	
	return 0
end

 
function condition_EVENT_ANY_GADGET_DIE_388(context, evt)
	if 1775 ~= evt.param1 then
		return false
	end
	
	return true
end

 
function action_EVENT_ANY_GADGET_DIE_388(context, evt)
	 
	if 0 ~= ScriptLib.ChangeGroupVariableValue(context, "Key", 1) then
	  return -1
	end
	
	return 0
end

 
function condition_EVENT_ANY_GADGET_DIE_389(context, evt)
	if 1776 ~= evt.param1 then
		return false
	end
	
	return true
end

 
function action_EVENT_ANY_GADGET_DIE_389(context, evt)
	 
	if 0 ~= ScriptLib.ChangeGroupVariableValue(context, "Key", 1) then
	  return -1
	end
	
	return 0
end

 
function condition_EVENT_VARIABLE_CHANGE_390(context, evt)
	 
	if ScriptLib.GetGroupVariableValue(context, "Key") ~= 3 then
			return false
	end
	
	return true
end

 
function action_EVENT_VARIABLE_CHANGE_390(context, evt)
	 
	if 0 ~= ScriptLib.CreateGroupTimerEvent(context, 133001088, "questfinish", 5) then
	  return -1
	end
	
	 
	if 0 ~= ScriptLib.CreateGroupTimerEvent(context, 133001109, "chest", 1.4) then
	  return -1
	end
	
	return 0
end

 

 
function action_EVENT_TIMER_EVENT_391(context, evt)
	 
	if 0 ~= ScriptLib.AddQuestProgress(context, "jianzhong") then
	  return -1
	end
	
	return 0
end
