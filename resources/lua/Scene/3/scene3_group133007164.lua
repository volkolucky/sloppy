 
 
 
 
 

 
monsters = {
	{ config_id = 261, monster_id = 21030101, pos = { x = 2208.3, y = 214.4, z = -42.4 }, rot = { x = 0.0, y = 223.5, z = 0.0 }, level = 18, drop_id = 303004, disableWander = true },
	{ config_id = 262, monster_id = 21010901, pos = { x = 2213.4, y = 215.1, z = -45.1 }, rot = { x = 0.0, y = 200.1, z = 0.0 }, level = 18, drop_id = 303004, disableWander = true, pose_id = 9003 },
	{ config_id = 263, monster_id = 21010201, pos = { x = 2215.7, y = 215.5, z = -42.5 }, rot = { x = 0.0, y = 242.2, z = 0.0 }, level = 18, drop_id = 303004, disableWander = true, pose_id = 9003 }
}

 
npcs = {
}

 
gadgets = {
	{ config_id = 633, gadget_id = 70210022, pos = { x = 2212.4, y = 215.3, z = -38.7 }, rot = { x = 0.0, y = 177.8, z = 0.0 }, level = 1, chest_drop_id = 403105, state = GadgetState.ChestLocked, isOneoff = true, persistent = true },
	{ config_id = 634, gadget_id = 70310004, pos = { x = 2212.3, y = 215.2, z = -40.9 }, rot = { x = 0.0, y = 332.5, z = 0.0 }, level = 1, state = GadgetState.GearStart }
}

 
regions = {
	{ config_id = 283, shape = RegionShape.SPHERE, radius = 5, pos = { x = 2213.0, y = 215.3, z = -40.0 } }
}

 
triggers = {
	{ name = "ANY_MONSTER_DIE_283", event = EventType.EVENT_ANY_MONSTER_DIE, source = "", condition = "condition_EVENT_ANY_MONSTER_DIE_283", action = "action_EVENT_ANY_MONSTER_DIE_283" }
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
		 
		 
		monsters = { 261, 262, 263 },
		gadgets = { 633, 634 },
		regions = { 283 },
		triggers = { "ANY_MONSTER_DIE_283" },
		rand_weight = 100
	}
}

 
 
 
 
 

 
function condition_EVENT_ANY_MONSTER_DIE_283(context, evt)
	 
	if ScriptLib.GetGroupMonsterCount(context) ~= 0 then
		return false
	end
	
	return true
end

 
function action_EVENT_ANY_MONSTER_DIE_283(context, evt)
	 
	if 0 ~= ScriptLib.SetGadgetStateByConfigId(context, 633, GadgetState.Default) then
			return -1
		end 
	
	return 0
end
