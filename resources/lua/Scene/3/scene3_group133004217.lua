 
 
 
 
 

 
monsters = {
	{ config_id = 632, monster_id = 22010101, pos = { x = 2676.0, y = 285.2, z = -399.3 }, rot = { x = 0.0, y = 0.0, z = 0.0 }, level = 15, drop_id = 303043 }
}

 
npcs = {
}

 
gadgets = {
	{ config_id = 1199, gadget_id = 70210032, pos = { x = 2675.7, y = 285.3, z = -403.6 }, rot = { x = 15.1, y = 271.4, z = 357.7 }, level = 1, chest_drop_id = 403343, state = GadgetState.ChestLocked, isOneoff = true, type = GadgetType.GADGET_WORLD_CHECT }
}

 
regions = {
	{ config_id = 233, shape = RegionShape.SPHERE, radius = 5, pos = { x = 2675.7, y = 285.4, z = -404.1 } }
}

 
triggers = {
	{ name = "ANY_MONSTER_DIE_233", event = EventType.EVENT_ANY_MONSTER_DIE, source = "", condition = "condition_EVENT_ANY_MONSTER_DIE_233", action = "action_EVENT_ANY_MONSTER_DIE_233", tlog_tag = "奔狼岭_217_怪物营地_结算" }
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
		 
		 
		monsters = { 632 },
		gadgets = { 1199 },
		regions = { 233 },
		triggers = { "ANY_MONSTER_DIE_233" },
		rand_weight = 100
	}
}

 
 
 
 
 

 
function condition_EVENT_ANY_MONSTER_DIE_233(context, evt)
	 
	if ScriptLib.GetGroupMonsterCount(context) ~= 0 then
		return false
	end
	
	return true
end

 
function action_EVENT_ANY_MONSTER_DIE_233(context, evt)
	 
	if 0 ~= ScriptLib.ChangeGroupGadget(context, { config_id = 1199, state = GadgetState.Default }) then
		return -1
	end
	
	return 0
end
