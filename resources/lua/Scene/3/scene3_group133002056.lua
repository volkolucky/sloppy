 
 
 
 
 

 
monsters = {
	{ config_id = 123, monster_id = 23040101, pos = { x = 1557.2, y = 243.8, z = -595.1 }, rot = { x = 0.0, y = 0.0, z = 0.0 }, level = 20, drop_id = 303145, disableWander = true, pose_id = 100 }
}

 
npcs = {
}

 
gadgets = {
}

 
regions = {
	{ config_id = 42, shape = RegionShape.SPHERE, radius = 5, pos = { x = 1524.6, y = 249.6, z = -551.5 } }
}

 
triggers = {
	{ name = "ANY_MONSTER_DIE_42", event = EventType.EVENT_ANY_MONSTER_DIE, source = "", condition = "condition_EVENT_ANY_MONSTER_DIE_42", action = "action_EVENT_ANY_MONSTER_DIE_42" }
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
		 
		 
		monsters = { 123 },
		gadgets = { },
		regions = { 42 },
		triggers = { "ANY_MONSTER_DIE_42" },
		rand_weight = 100
	}
}

 
 
 
 
 

 
function condition_EVENT_ANY_MONSTER_DIE_42(context, evt)
	 
	if ScriptLib.GetGroupMonsterCount(context) ~= 0 then
		return false
	end
	
	return true
end

 
function action_EVENT_ANY_MONSTER_DIE_42(context, evt)
	 
	if 0 ~= ScriptLib.CreateGadget(context, { config_id = 953 }) then
		return -1
	end
	
	return 0
end
