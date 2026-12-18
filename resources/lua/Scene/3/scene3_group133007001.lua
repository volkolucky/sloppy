 
 
 
 
 

 
monsters = {
}

 
npcs = {
}

 
gadgets = {
	{ config_id = 1, gadget_id = 70620004, pos = { x = 2698.4, y = 195.7, z = 158.2 }, rot = { x = 0.0, y = 118.1, z = 0.0 }, level = 1 },
	{ config_id = 191, gadget_id = 70620007, pos = { x = 2364.3, y = 221.1, z = -65.6 }, rot = { x = 0.0, y = 61.1, z = 0.0 }, level = 1 }
}

 
regions = {
	{ config_id = 27, shape = RegionShape.SPHERE, radius = 5, pos = { x = 2341.3, y = 220.0, z = -74.0 } }
}

 
triggers = {
	{ name = "QUEST_FINISH_27", event = EventType.EVENT_QUEST_FINISH, source = "", condition = "condition_EVENT_QUEST_FINISH_27", action = "action_EVENT_QUEST_FINISH_27", tlog_tag = "风龙_1_风墙门_关闭" }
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
		gadgets = { 1, 191 },
		regions = { 27 },
		triggers = { "QUEST_FINISH_27" },
		rand_weight = 100
	}
}

 
 
 
 
 

 
function condition_EVENT_QUEST_FINISH_27(context, evt)
	 
	 
	
	 
	if 38803 ~= evt.param1 then
		return false
	end
	
	 
	if 1 ~= evt.param2 then
		return false
	end
	
	return true
end

 
function action_EVENT_QUEST_FINISH_27(context, evt)
		 
		if 0 ~= ScriptLib.KillEntityByConfigId(context, { config_id = 191 }) then
		    return -1
		end
		
	
	return 0
end
