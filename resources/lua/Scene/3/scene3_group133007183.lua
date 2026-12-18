 
 
 
 
 

 
monsters = {
}

 
npcs = {
}

 
gadgets = {
}

 
regions = {
	{ config_id = 185, shape = RegionShape.SPHERE, radius = 5, pos = { x = 2638.3, y = 300.6, z = 133.1 } }
}

 
triggers = {
	{ name = "QUEST_FINISH_185", event = EventType.EVENT_QUEST_FINISH, source = "", condition = "condition_EVENT_QUEST_FINISH_185", action = "action_EVENT_QUEST_FINISH_185", tlog_tag = "风龙_183_天气_风平浪静" }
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
		regions = { 185 },
		triggers = { "QUEST_FINISH_185" },
		rand_weight = 100
	}
}

 
 
 
 
 

 
function condition_EVENT_QUEST_FINISH_185(context, evt)
	 
	 
	
	 
	if 39601 ~= evt.param1 then
		return false
	end
	
	 
	if 1 ~= evt.param2 then
		return false
	end
	
	return true
end

 
function action_EVENT_QUEST_FINISH_185(context, evt)
		 
		if 0 ~= ScriptLib.KillEntityByConfigId(context, { group_id = 133007004, config_id = 7 }) then
		    return -1
		end
		
	
		 
		if 0 ~= ScriptLib.KillEntityByConfigId(context, { group_id = 133007076, config_id = 300 }) then
		    return -1
		end
		
	
		 
		if 0 ~= ScriptLib.KillEntityByConfigId(context, {group_id = 133007078,  config_id = 304 }) then
		    return -1
		end
		
	
		 
		if 0 ~= ScriptLib.KillEntityByConfigId(context, { group_id = 133007079, config_id = 306 }) then
		    return -1
		end
		
	
		 
		if 0 ~= ScriptLib.KillEntityByConfigId(context, { group_id = 133007001, config_id = 1 }) then
		    return -1
		end
		
	
	return 0
end
