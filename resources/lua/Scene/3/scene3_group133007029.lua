 
 
 
 
 

 
monsters = {
}

 
npcs = {
}

 
gadgets = {
}

 
regions = {
	{ config_id = 22, shape = RegionShape.SPHERE, radius = 5, pos = { x = 2659.4, y = 300.9, z = 118.6 } }
}

 
triggers = {
	{ name = "QUEST_FINISH_22", event = EventType.EVENT_QUEST_FINISH, source = "", condition = "condition_EVENT_QUEST_FINISH_22", action = "action_EVENT_QUEST_FINISH_22" }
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
		gadgets = { },
		regions = { 22 },
		triggers = { "QUEST_FINISH_22" },
		rand_weight = 100
	}
}

 
 
 
 
 

 
function condition_EVENT_QUEST_FINISH_22(context, evt)
	 
	 
	
	 
	if 39301 ~= evt.param1 then
		return false
	end
	
	 
	if 1 ~= evt.param2 then
		return false
	end
	
	return true
end

 
function action_EVENT_QUEST_FINISH_22(context, evt)
	 
	if 0 ~= ScriptLib.UnlockScenePoint(context, 38) then
		return -1
	end
	
	return 0
end
