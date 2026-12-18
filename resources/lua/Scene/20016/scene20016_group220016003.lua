 
 
 
 
 

 
monsters = {
}

 
npcs = {
}

 
gadgets = {
	{ config_id = 10, gadget_id = 70350003, pos = { x = 353.2, y = -18.4, z = 322.6 }, rot = { x = 0.0, y = 0.0, z = 0.0 }, level = 1 },
	{ config_id = 11, gadget_id = 70350003, pos = { x = 333.3, y = -18.3, z = 322.5 }, rot = { x = 0.0, y = 0.0, z = 0.0 }, level = 1 },
	{ config_id = 12, gadget_id = 70350003, pos = { x = 343.3, y = -18.4, z = 322.6 }, rot = { x = 0.0, y = 0.0, z = 0.0 }, level = 1 },
	{ config_id = 26, gadget_id = 70350003, pos = { x = 343.3, y = -11.4, z = 291.5 }, rot = { x = 0.0, y = 0.0, z = 0.0 }, level = 1 },
	{ config_id = 27, gadget_id = 70350003, pos = { x = 353.3, y = -19.0, z = 368.4 }, rot = { x = 0.0, y = 0.0, z = 0.0 }, level = 1 },
	{ config_id = 28, gadget_id = 70350003, pos = { x = 333.2, y = -19.0, z = 368.4 }, rot = { x = 0.0, y = 0.0, z = 0.0 }, level = 1 },
	{ config_id = 29, gadget_id = 70350003, pos = { x = 343.4, y = -19.0, z = 368.3 }, rot = { x = 0.0, y = 0.0, z = 0.0 }, level = 1 },
	{ config_id = 38, gadget_id = 70350003, pos = { x = 333.3, y = -11.4, z = 291.6 }, rot = { x = 0.0, y = 0.0, z = 0.0 }, level = 1 },
	{ config_id = 39, gadget_id = 70350003, pos = { x = 353.2, y = -11.4, z = 291.6 }, rot = { x = 0.0, y = 0.0, z = 0.0 }, level = 1 },
	{ config_id = 40, gadget_id = 70210051, pos = { x = 342.6, y = -19.3, z = 335.3 }, rot = { x = 0.0, y = 0.0, z = 0.0 }, level = 1, chest_drop_id = 403244, type = GadgetType.GADGET_DUNGEON_PASS_CHEST }
}

 
regions = {
	{ config_id = 8, shape = RegionShape.SPHERE, radius = 5, pos = { x = 343.6, y = -19.3, z = 340.3 } },
	{ config_id = 9, shape = RegionShape.SPHERE, radius = 5, pos = { x = 342.5, y = -19.3, z = 330.7 } },
	{ config_id = 10, shape = RegionShape.SPHERE, radius = 7.3, pos = { x = 342.8, y = -23.7, z = 384.2 } }
}

 
triggers = {
	{ name = "QUEST_FINISH_8", event = EventType.EVENT_QUEST_FINISH, source = "", condition = "condition_EVENT_QUEST_FINISH_8", action = "action_EVENT_QUEST_FINISH_8", trigger_count = 0 },
	{ name = "TIMER_EVENT_9", event = EventType.EVENT_TIMER_EVENT, source = "", condition = "condition_EVENT_TIMER_EVENT_9", action = "action_EVENT_TIMER_EVENT_9" },
	{ name = "ENTER_REGION_10", event = EventType.EVENT_ENTER_REGION, source = "", condition = "condition_EVENT_ENTER_REGION_10", action = "action_EVENT_ENTER_REGION_10" }
}

 
variables = {
}

 
 
 
 
 

 
init_config = {
	suite = 1,
	rand_suite = true,
	npcs = { }
}

 
 
 
 
 

suites = {
	{
		 
		 
		monsters = { },
		gadgets = { 10, 11, 12, 26, 27, 28, 29, 38, 39 },
		regions = { 8, 9, 10 },
		triggers = { "QUEST_FINISH_8", "TIMER_EVENT_9", "ENTER_REGION_10" },
		rand_weight = 100
	}
}

 
 
 
 
 

 
function condition_EVENT_QUEST_FINISH_8(context, evt)
	 
	 
	
	 
	if 46306 ~= evt.param1 then
		return false
	end
	
	 
	if 1 ~= evt.param2 then
		return false
	end
	
	ScriptLib.PrintLog("quest 46306 finish")
	return true
end

 
function action_EVENT_QUEST_FINISH_8(context, evt)
	 
	if 0 ~= ScriptLib.SetGadgetStateByConfigId(context, 12, GadgetState.GearStart) then
			return -1
		end 
	 
	if 0 ~= ScriptLib.CreateGroupTimerEvent(context, 220016003, "Power", 0) then
	  return -1
	end
	
	 
	if 0 ~= ScriptLib.ShowReminder(context, 1001001) then
		return -1
	end
	
	return 0
end

 
function condition_EVENT_TIMER_EVENT_9(context, evt)
	if  "Power" ~= evt.source_name then
		return false
	end
	
	return true
end

 
function action_EVENT_TIMER_EVENT_9(context, evt)
	 
	if 0 ~= ScriptLib.SetMonsterBattleByGroup(context, 1, 9, 220016008) then
	  return -1
	end
	
	 
	if 0 ~= ScriptLib.SetGadgetStateByConfigId(context, 29, GadgetState.Default) then
			return -1
		end 
	
	return 0
end

 
function condition_EVENT_ENTER_REGION_10(context, evt)
	if evt.param1 ~= 10 then return false end
	
	 
	if ScriptLib.GetRegionEntityCount(context, { region_eid = evt.source_eid, entity_type = EntityType.AVATAR }) < 1 then
		return false
	end
	
	return true
end

 
function action_EVENT_ENTER_REGION_10(context, evt)
	 
	if 0 ~= ScriptLib.SetGadgetStateByConfigId(context, 29, GadgetState.GearStart) then
			return -1
		end 
	
	return 0
end
