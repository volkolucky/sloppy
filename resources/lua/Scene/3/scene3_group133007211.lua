 
 
 
 
 

 
monsters = {
	{ config_id = 371, monster_id = 21010401, pos = { x = 2043.7, y = 208.5, z = -63.3 }, rot = { x = 0.0, y = 223.5, z = 0.0 }, level = 18, drop_id = 303004, disableWander = true, pose_id = 9002 },
	{ config_id = 372, monster_id = 21010401, pos = { x = 2046.2, y = 208.4, z = -66.5 }, rot = { x = 0.0, y = 200.1, z = 0.0 }, level = 18, drop_id = 303004, disableWander = true, pose_id = 9003 },
	{ config_id = 373, monster_id = 21010201, pos = { x = 2048.5, y = 208.5, z = -63.9 }, rot = { x = 0.0, y = 242.2, z = 0.0 }, level = 18, drop_id = 303004, disableWander = true, pose_id = 9003 }
}

 
npcs = {
}

 
gadgets = {
	{ config_id = 927, gadget_id = 70210022, pos = { x = 2048.4, y = 208.3, z = -66.9 }, rot = { x = 0.0, y = 303.1, z = 0.0 }, level = 1, chest_drop_id = 403104, state = GadgetState.ChestLocked, isOneoff = true, persistent = true },
	{ config_id = 928, gadget_id = 70310009, pos = { x = 2045.8, y = 208.5, z = -63.6 }, rot = { x = 0.0, y = 332.5, z = 0.0 }, level = 1, state = GadgetState.GearStart }
}

 
regions = {
	{ config_id = 284, shape = RegionShape.SPHERE, radius = 5, pos = { x = 2048.9, y = 206.3, z = -64.8 } }
}

 
triggers = {
	{ name = "ANY_MONSTER_DIE_284", event = EventType.EVENT_ANY_MONSTER_DIE, source = "", condition = "condition_EVENT_ANY_MONSTER_DIE_284", action = "action_EVENT_ANY_MONSTER_DIE_284" }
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
		 
		 
		monsters = { 371, 372, 373 },
		gadgets = { 927, 928 },
		regions = { 284 },
		triggers = { "ANY_MONSTER_DIE_284" },
		rand_weight = 100
	}
}

 
 
 
 
 

 
function condition_EVENT_ANY_MONSTER_DIE_284(context, evt)
	 
	if ScriptLib.GetGroupMonsterCount(context) ~= 0 then
		return false
	end
	
	return true
end

 
function action_EVENT_ANY_MONSTER_DIE_284(context, evt)
	 
	if 0 ~= ScriptLib.SetGadgetStateByConfigId(context, 927, GadgetState.Default) then
			return -1
		end 
	
	return 0
end
