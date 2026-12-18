 
 
 
 
 

 
monsters = {
}

 
npcs = {
}

 
gadgets = {
}

 
regions = {
	{ config_id = 279, shape = RegionShape.SPHERE, radius = 5, pos = { x = 2390.8, y = 284.1, z = -1751.8 } },
	{ config_id = 280, shape = RegionShape.SPHERE, radius = 5, pos = { x = 2388.9, y = 283.9, z = -1721.4 } },
	{ config_id = 281, shape = RegionShape.SPHERE, radius = 5, pos = { x = 2368.7, y = 284.6, z = -1696.6 } }
}

 
triggers = {
	{ name = "ENTER_REGION_279", event = EventType.EVENT_ENTER_REGION, source = "2", condition = "", action = "action_EVENT_ENTER_REGION_279" },
	{ name = "ENTER_REGION_280", event = EventType.EVENT_ENTER_REGION, source = "2", condition = "", action = "action_EVENT_ENTER_REGION_280" },
	{ name = "ENTER_REGION_281", event = EventType.EVENT_ENTER_REGION, source = "2", condition = "", action = "action_EVENT_ENTER_REGION_281" }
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
		regions = { 279, 280, 281 },
		triggers = { "ENTER_REGION_279", "ENTER_REGION_280", "ENTER_REGION_281" },
		rand_weight = 100
	}
}

 
 
 
 
 

 

 
function action_EVENT_ENTER_REGION_279(context, evt)
	 
	if 0 ~= ScriptLib.SetMonsterBattleByGroup(context, 1, 567, 133003098) then
	  return -1
	end
	
	return 0
end

 

 
function action_EVENT_ENTER_REGION_280(context, evt)
	 
	if 0 ~= ScriptLib.SetMonsterBattleByGroup(context, 1, 570, 133003098) then
	  return -1
	end
	
	return 0
end

 

 
function action_EVENT_ENTER_REGION_281(context, evt)
	 
	if 0 ~= ScriptLib.SetMonsterBattleByGroup(context, 1, 573, 133003098) then
	  return -1
	end
	
	return 0
end
