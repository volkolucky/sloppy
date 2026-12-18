 
 
 
 
 

 
monsters = {
	{ config_id = 1442, monster_id = 21010201, pos = { x = 2187.1, y = 221.1, z = -1148.7 }, rot = { x = 0.0, y = 8.2, z = 0.0 }, level = 2, drop_id = 303041 }
}

 
npcs = {
}

 
gadgets = {
}

 
regions = {
	{ config_id = 517, shape = RegionShape.SPHERE, radius = 5, pos = { x = 2188.1, y = 221.0, z = -1149.0 } }
}

 
triggers = {
	{ name = "ANY_MONSTER_DIE_517", event = EventType.EVENT_ANY_MONSTER_DIE, source = "", condition = "condition_EVENT_ANY_MONSTER_DIE_517", action = "action_EVENT_ANY_MONSTER_DIE_517" }
}

 
variables = {
}

 
 
 
 
 

 
init_config = {
	suite = 2,
	rand_suite = false,
	npcs = { }
}

 
 
 
 
 

suites = {
	{
		 
		 
		monsters = { 1442 },
		gadgets = { },
		regions = { 517 },
		triggers = { "ANY_MONSTER_DIE_517" },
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

 
 
 
 
 

 
function condition_EVENT_ANY_MONSTER_DIE_517(context, evt)
	 
	if ScriptLib.GetGroupMonsterCount(context) ~= 0 then
		return false
	end
	
	return true
end

 
function action_EVENT_ANY_MONSTER_DIE_517(context, evt)
	 
	if 0 ~= ScriptLib.AddQuestProgress(context, "133003435") then
	  return -1
	end
	
	return 0
end
