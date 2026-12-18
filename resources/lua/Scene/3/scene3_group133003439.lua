 
 
 
 
 

 
monsters = {
}

 
npcs = {
}

 
gadgets = {
	{ config_id = 3834, gadget_id = 70380002, pos = { x = 2288.8, y = 213.0, z = -1126.6 }, rot = { x = 0.0, y = 130.5, z = 0.0 }, level = 1, drop_id = 180002, route_id = 3003233, save_route = true },
	{ config_id = 4115, gadget_id = 70210021, pos = { x = 2292.7, y = 209.8, z = -1122.8 }, rot = { x = 359.4, y = 142.3, z = 354.7 }, level = 1, chest_drop_id = 181001, showcutscene = true, isOneoff = true, persistent = true, type = GadgetType.GADGET_WORLD_CHECT }
}

 
regions = {
	{ config_id = 510, shape = RegionShape.SPHERE, radius = 5, pos = { x = 2273.1, y = 209.2, z = -1125.1 } },
	{ config_id = 539, shape = RegionShape.SPHERE, radius = 5, pos = { x = 2293.0, y = 209.7, z = -1124.1 } },
	{ config_id = 542, shape = RegionShape.SPHERE, radius = 5, pos = { x = 2295.1, y = 210.0, z = -1121.7 } }
}

 
triggers = {
	{ name = "ANY_GADGET_DIE_510", event = EventType.EVENT_ANY_GADGET_DIE, source = "", condition = "condition_EVENT_ANY_GADGET_DIE_510", action = "action_EVENT_ANY_GADGET_DIE_510" },
	{ name = "QUEST_START_539", event = EventType.EVENT_QUEST_START, source = "35404", condition = "condition_EVENT_QUEST_START_539", action = "action_EVENT_QUEST_START_539", trigger_count = 0 },
	{ name = "TIMER_EVENT_542", event = EventType.EVENT_TIMER_EVENT, source = "born", condition = "", action = "action_EVENT_TIMER_EVENT_542" }
}

 
variables = {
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
		regions = { 510, 539, 542 },
		triggers = { "ANY_GADGET_DIE_510", "QUEST_START_539", "TIMER_EVENT_542" },
		rand_weight = 100
	}
}

 
 
 
 
 

 
function condition_EVENT_ANY_GADGET_DIE_510(context, evt)
	if 3834 ~= evt.param1 then
		return false
	end
	
	return true
end

 
function action_EVENT_ANY_GADGET_DIE_510(context, evt)
	 
	if 0 ~= ScriptLib.AddQuestProgress(context, "133003079") then
	  return -1
	end
	
	 
	if 0 ~= ScriptLib.CreateGadget(context, { config_id = 4115 }) then
		return -1
	end
	
	return 0
end

 
function condition_EVENT_QUEST_START_539(context, evt)
	if 35404 ~= evt.param1 then
		return false
	end
	
	return true
end

 
function action_EVENT_QUEST_START_539(context, evt)
	 
	if 0 ~= ScriptLib.CreateGroupTimerEvent(context, 133003439, "born", 4) then
	  return -1
	end
	
	return 0
end

 

 
function action_EVENT_TIMER_EVENT_542(context, evt)
	 
	if 0 ~= ScriptLib.CreateGadget(context, { config_id = 3834 }) then
		return -1
	end
	
	return 0
end
