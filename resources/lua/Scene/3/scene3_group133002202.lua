 
 
 
 
 

 
monsters = {
}

 
npcs = {
}

 
gadgets = {
}

 
regions = {
	{ config_id = 198, shape = RegionShape.SPHERE, radius = 5, pos = { x = 1741.2, y = 271.5, z = -925.6 } }
}

 
triggers = {
	{ name = "QUEST_FINISH_198", event = EventType.EVENT_QUEST_FINISH, source = "46204", condition = "condition_EVENT_QUEST_FINISH_198", action = "action_EVENT_QUEST_FINISH_198" }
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
		regions = { 198 },
		triggers = { "QUEST_FINISH_198" },
		rand_weight = 100
	}
}

 
 
 
 
 

 
function condition_EVENT_QUEST_FINISH_198(context, evt)
	 
	 
	
	 
	if 46204 ~= evt.param1 then
		return false
	end
	
	 
	if 1 ~= evt.param2 then
		return false
	end
	
	return true
end

 
function action_EVENT_QUEST_FINISH_198(context, evt)
		 
		if 0 ~= ScriptLib.RefreshGroup(context, { group_id = 133002173, suite = 1 }) then
			return -1
		end
	
	return 0
end
