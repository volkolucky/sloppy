 
 
 
 
 

 
monsters = {
	{ config_id = 21, monster_id = 21010301, pos = { x = -100.8, y = -12.9, z = 127.2 }, rot = { x = 0.0, y = 89.3, z = 0.0 }, level = 0, drop_id = 1100109 },
	{ config_id = 22, monster_id = 21010301, pos = { x = -100.6, y = -12.9, z = 124.2 }, rot = { x = 0.0, y = 89.3, z = 0.0 }, level = 0, drop_id = 1100109 }
}

 
npcs = {
}

 
gadgets = {
}

 
regions = {
	{ config_id = 40, shape = RegionShape.SPHERE, radius = 5, pos = { x = -81.5, y = -15.4, z = 120.2 } }
}

 
triggers = {
	{ name = "ANY_MONSTER_DIE_40", event = EventType.EVENT_ANY_MONSTER_DIE, source = "", condition = "condition_EVENT_ANY_MONSTER_DIE_40", action = "action_EVENT_ANY_MONSTER_DIE_40" }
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
		 
		 
		monsters = { 21, 22 },
		gadgets = { },
		regions = { 40 },
		triggers = { "ANY_MONSTER_DIE_40" },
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

 
 
 
 
 

 
function condition_EVENT_ANY_MONSTER_DIE_40(context, evt)
	 
	if ScriptLib.GetGroupMonsterCount(context) ~= 0 then
		return false
	end
	
	return true
end

 
function action_EVENT_ANY_MONSTER_DIE_40(context, evt)
	 
	if 0 ~= ScriptLib.SetGroupGadgetStateByConfigId(context, 220009002, 56, GadgetState.GearStart) then
			return -1
		end 
	
	return 0
end
