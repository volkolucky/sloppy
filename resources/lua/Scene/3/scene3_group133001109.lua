 
 
 
 
 

 
monsters = {
}

 
npcs = {
}

 
gadgets = {
	{ config_id = 1781, gadget_id = 70210052, pos = { x = 1372.9, y = 235.8, z = -1569.8 }, rot = { x = 0.0, y = 48.7, z = 0.0 }, level = 1, chest_drop_id = 403283, state = GadgetState.ChestLocked, isOneoff = true, persistent = true }
}

 
regions = {
	{ config_id = 294, shape = RegionShape.SPHERE, radius = 5, pos = { x = 1371.8, y = 236.0, z = -1569.1 } },
	{ config_id = 392, shape = RegionShape.SPHERE, radius = 5, pos = { x = 1372.8, y = 235.4, z = -1566.3 } },
	{ config_id = 427, shape = RegionShape.SPHERE, radius = 5, pos = { x = 1379.4, y = 243.9, z = -1564.8 } }
}

 
triggers = {
	{ name = "CLIENT_EXECUTE_294", event = EventType.EVENT_CLIENT_EXECUTE, source = "ChestStateChange", condition = "", action = "action_EVENT_CLIENT_EXECUTE_294", trigger_count = 0 },
	{ name = "TIMER_EVENT_392", event = EventType.EVENT_TIMER_EVENT, source = "chest", condition = "", action = "action_EVENT_TIMER_EVENT_392", trigger_count = 0 },
	{ name = "GADGET_STATE_CHANGE_427", event = EventType.EVENT_GADGET_STATE_CHANGE, source = "", condition = "condition_EVENT_GADGET_STATE_CHANGE_427", action = "action_EVENT_GADGET_STATE_CHANGE_427", tlog_tag = "打开剑冢宝箱" }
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
		gadgets = { 1781 },
		regions = { 294, 392, 427 },
		triggers = { "CLIENT_EXECUTE_294", "TIMER_EVENT_392", "GADGET_STATE_CHANGE_427" },
		rand_weight = 100
	}
}

 
 
 
 
 

 

 
function action_EVENT_CLIENT_EXECUTE_294(context, evt)
	if evt.param1 == 0 then
		local this_chest = ScriptLib.GetGadgetConfigId(context, { gadget_eid = evt.source_eid })
		local this_group = ScriptLib.GetContextGroupId(context)
		ScriptLib.SetGroupGadgetStateByConfigId(context, this_group, this_chest, GadgetState.Default)
		return 0
	end
end

 

 
function action_EVENT_TIMER_EVENT_392(context, evt)
	 
	if 0 ~= ScriptLib.SetGadgetStateByConfigId(context, 1781, GadgetState.Default) then
			return -1
		end 
	
	return 0
end

 
function condition_EVENT_GADGET_STATE_CHANGE_427(context, evt)
	if 1781 ~= evt.param2 or GadgetState.ChestOpened ~= evt.param1 then
		return false
	end
	
	return true
end

 
function action_EVENT_GADGET_STATE_CHANGE_427(context, evt)
	 
	if 0 ~= ScriptLib.AddQuestProgress(context, "JZFinal") then
	  return -1
	end
	
	return 0
end
