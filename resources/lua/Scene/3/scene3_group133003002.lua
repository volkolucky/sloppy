 
 
 
 
 

 
monsters = {
	{ config_id = 439, monster_id = 20011202, pos = { x = 2561.6, y = 211.6, z = -1342.4 }, rot = { x = 0.0, y = 341.9, z = 0.0 }, level = 1, disableWander = true }
}

 
npcs = {
}

 
gadgets = {
}

 
regions = {
	{ config_id = 514, shape = RegionShape.SPHERE, radius = 5, pos = { x = 2564.0, y = 212.0, z = -1339.9 } },
	{ config_id = 529, shape = RegionShape.SPHERE, radius = 5, pos = { x = 2564.8, y = 212.6, z = -1335.6 } },
	{ config_id = 530, shape = RegionShape.SPHERE, radius = 5, pos = { x = 2564.8, y = 213.0, z = -1333.4 } }
}

 
triggers = {
	{ name = "ANY_MONSTER_DIE_514", event = EventType.EVENT_ANY_MONSTER_DIE, source = "", condition = "condition_EVENT_ANY_MONSTER_DIE_514", action = "action_EVENT_ANY_MONSTER_DIE_514", trigger_count = 0 },
	{ name = "ANY_MONSTER_LIVE_529", event = EventType.EVENT_ANY_MONSTER_LIVE, source = "", condition = "condition_EVENT_ANY_MONSTER_LIVE_529", action = "action_EVENT_ANY_MONSTER_LIVE_529" },
	{ name = "TIMER_EVENT_530", event = EventType.EVENT_TIMER_EVENT, source = "delay1", condition = "", action = "action_EVENT_TIMER_EVENT_530" }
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
		regions = { },
		triggers = { },
		rand_weight = 100
	},
	{
		 
		 
		monsters = { 439 },
		gadgets = { },
		regions = { 514, 529, 530 },
		triggers = { "ANY_MONSTER_DIE_514", "ANY_MONSTER_LIVE_529", "TIMER_EVENT_530" },
		rand_weight = 100
	},
	{
		 
		 
		monsters = { },
		gadgets = { },
		regions = { },
		triggers = { },
		rand_weight = 100
	},
	{
		 
		 
		monsters = { },
		gadgets = { },
		regions = { },
		triggers = { },
		rand_weight = 100
	}
}

 
 
 
 
 

 
function condition_EVENT_ANY_MONSTER_DIE_514(context, evt)
	 
	if ScriptLib.GetGroupMonsterCount(context) ~= 0 then
		return false
	end
	
	return true
end

 
function action_EVENT_ANY_MONSTER_DIE_514(context, evt)
	 
	if 0 ~= ScriptLib.AddQuestProgress(context, "1330030022") then
	  return -1
	end
	
	return 0
end

 
function condition_EVENT_ANY_MONSTER_LIVE_529(context, evt)
	if 439 ~= evt.param1 then
		return false
	end
	
	return true
end

 
function action_EVENT_ANY_MONSTER_LIVE_529(context, evt)
	 
	if 0 ~= ScriptLib.CreateGroupTimerEvent(context, 133003002, "delay1", 2) then
	  return -1
	end
	
	return 0
end

 

 
function action_EVENT_TIMER_EVENT_530(context, evt)
	 
	if 0 ~= ScriptLib.AddQuestProgress(context, "133003002delay1") then
	  return -1
	end
	
	return 0
end
