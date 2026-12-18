 
 
 
 
 

 
monsters = {
	{ config_id = 34, monster_id = 20011201, pos = { x = 153.3, y = 39.5, z = 115.1 }, rot = { x = 0.0, y = 0.0, z = 0.0 }, level = 0 },
	{ config_id = 35, monster_id = 20011201, pos = { x = 153.2, y = 39.5, z = 120.3 }, rot = { x = 0.0, y = 0.0, z = 0.0 }, level = 0 },
	{ config_id = 36, monster_id = 20011201, pos = { x = 152.7, y = 39.5, z = 125.4 }, rot = { x = 0.0, y = 0.0, z = 0.0 }, level = 0 },
	{ config_id = 37, monster_id = 20011201, pos = { x = 148.3, y = 39.6, z = 116.0 }, rot = { x = 0.0, y = 0.0, z = 0.0 }, level = 0 },
	{ config_id = 38, monster_id = 20011201, pos = { x = 148.5, y = 39.5, z = 124.8 }, rot = { x = 0.0, y = 0.0, z = 0.0 }, level = 0 }
}

 
npcs = {
}

 
gadgets = {
}

 
regions = {
	{ config_id = 2, shape = RegionShape.SPHERE, radius = 5, pos = { x = 169.0, y = 42.0, z = 121.4 } }
}

 
triggers = {
	{ name = "ANY_MONSTER_DIE_2", event = EventType.EVENT_ANY_MONSTER_DIE, source = "", condition = "condition_EVENT_ANY_MONSTER_DIE_2", action = "action_EVENT_ANY_MONSTER_DIE_2" }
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
		 
		 
		monsters = { 34, 35, 36, 37, 38 },
		gadgets = { },
		regions = { 2 },
		triggers = { "ANY_MONSTER_DIE_2" },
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

 
 
 
 
 

 
function condition_EVENT_ANY_MONSTER_DIE_2(context, evt)
	 
	if ScriptLib.GetGroupMonsterCount(context) ~= 0 then
		return false
	end
	
	return true
end

 
function action_EVENT_ANY_MONSTER_DIE_2(context, evt)
	 
	if 0 ~= ScriptLib.SetGroupGadgetStateByConfigId(context, 250001003, 77, GadgetState.Default) then
			return -1
		end 
	
	 
	if 0 ~= ScriptLib.SetGroupGadgetStateByConfigId(context, 250001003, 23, GadgetState.GearStart) then
			return -1
		end 
	
	return 0
end
