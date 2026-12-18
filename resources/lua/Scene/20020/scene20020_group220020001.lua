 
 
 
 
 

 
monsters = {
	{ config_id = 1, monster_id = 29010103, pos = { x = 0.0, y = 0.0, z = 0.0 }, rot = { x = 0.0, y = 0.0, z = 0.0 }, level = 0 }
}

 
npcs = {
}

 
gadgets = {
}

 
regions = {
	{ config_id = 1, shape = RegionShape.SPHERE, radius = 5, pos = { x = 9.0, y = 3.1, z = 1.7 } }
}

 
triggers = {
	{ name = "SPECIFIC_MONSTER_HP_CHANGE_1", event = EventType.EVENT_SPECIFIC_MONSTER_HP_CHANGE, source = "1", condition = "condition_EVENT_SPECIFIC_MONSTER_HP_CHANGE_1", action = "action_EVENT_SPECIFIC_MONSTER_HP_CHANGE_1" }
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
		 
		 
		monsters = { 1 },
		gadgets = { },
		regions = { 1 },
		triggers = { "SPECIFIC_MONSTER_HP_CHANGE_1" },
		rand_weight = 100
	}
}

 
 
 
 
 

 
function condition_EVENT_SPECIFIC_MONSTER_HP_CHANGE_1(context, evt)
	  
	if evt.type ~= EventType.EVENT_SPECIFIC_MONSTER_HP_CHANGE or evt.param3 > 20 then
		return false
	end
	
	return true
end

 
function action_EVENT_SPECIFIC_MONSTER_HP_CHANGE_1(context, evt)
	 
	if 0 ~= ScriptLib.AddQuestProgress(context, "220020001") then
	  return -1
	end
	
	return 0
end
