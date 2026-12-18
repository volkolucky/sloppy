 
 
 
 
 

 
monsters = {
	{ config_id = 539, monster_id = 21020201, pos = { x = 2620.5, y = 254.1, z = -1679.8 }, rot = { x = 0.0, y = 332.9, z = 0.0 }, level = 12, drop_id = 303103 }
}

 
npcs = {
}

 
gadgets = {
	{ config_id = 2858, gadget_id = 70210032, pos = { x = 2634.7, y = 254.3, z = -1689.3 }, rot = { x = 0.0, y = 333.9, z = 354.6 }, level = 1, chest_drop_id = 403123, state = GadgetState.ChestLocked, isOneoff = true }
}

 
regions = {
	{ config_id = 531, shape = RegionShape.SPHERE, radius = 5, pos = { x = 2629.2, y = 254.0, z = -1683.3 } }
}

 
triggers = {
	{ name = "ANY_MONSTER_DIE_531", event = EventType.EVENT_ANY_MONSTER_DIE, source = "", condition = "condition_EVENT_ANY_MONSTER_DIE_531", action = "action_EVENT_ANY_MONSTER_DIE_531" }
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
		 
		 
		monsters = { 539 },
		gadgets = { 2858 },
		regions = { 531 },
		triggers = { "ANY_MONSTER_DIE_531" },
		rand_weight = 100
	}
}

 
 
 
 
 

 
function condition_EVENT_ANY_MONSTER_DIE_531(context, evt)
	 
	if ScriptLib.GetGroupMonsterCount(context) ~= 0 then
		return false
	end
	
	return true
end

 
function action_EVENT_ANY_MONSTER_DIE_531(context, evt)
	 
	if 0 ~= ScriptLib.ChangeGroupGadget(context, { config_id = 2858, state = GadgetState.Default }) then
		return -1
	end
	
	return 0
end
