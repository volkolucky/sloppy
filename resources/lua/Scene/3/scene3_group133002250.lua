 
 
 
 
 

 
monsters = {
	{ config_id = 823, monster_id = 21010301, pos = { x = 1967.9, y = 220.5, z = -589.5 }, rot = { x = 0.0, y = 112.9, z = 0.0 }, level = 7, drop_id = 303002, disableWander = true, pose_id = 0 },
	{ config_id = 824, monster_id = 21010301, pos = { x = 1969.0, y = 221.1, z = -575.5 }, rot = { x = 0.0, y = 112.9, z = 0.0 }, level = 7, drop_id = 303002, disableWander = true, pose_id = 0 },
	{ config_id = 825, monster_id = 21010601, pos = { x = 1938.8, y = 224.1, z = -564.1 }, rot = { x = 0.0, y = 146.2, z = 0.0 }, level = 7, drop_id = 303002, disableWander = true, pose_id = 9003 },
	{ config_id = 826, monster_id = 21010301, pos = { x = 1948.4, y = 219.9, z = -567.4 }, rot = { x = 0.0, y = 278.6, z = 0.0 }, level = 7, drop_id = 303002, disableWander = true, pose_id = 0 }
}

 
npcs = {
}

 
gadgets = {
	{ config_id = 2121, gadget_id = 70210032, pos = { x = 1935.9, y = 224.7, z = -560.2 }, rot = { x = 0.0, y = 118.2, z = 0.0 }, level = 1, chest_drop_id = 403122, state = GadgetState.ChestLocked, isOneoff = true, persistent = true, type = GadgetType.GADGET_WORLD_CHECT }
}

 
regions = {
	{ config_id = 293, shape = RegionShape.SPHERE, radius = 5, pos = { x = 1947.4, y = 219.7, z = -565.9 } }
}

 
triggers = {
	{ name = "ANY_MONSTER_DIE_293", event = EventType.EVENT_ANY_MONSTER_DIE, source = "", condition = "condition_EVENT_ANY_MONSTER_DIE_293", action = "action_EVENT_ANY_MONSTER_DIE_293", tlog_tag = "酒庄_250_醉汉峡营地清剿_清剿完成" }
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
		 
		 
		monsters = { 823, 824, 825, 826 },
		gadgets = { 2121 },
		regions = { 293 },
		triggers = { "ANY_MONSTER_DIE_293" },
		rand_weight = 100
	}
}

 
 
 
 
 

 
function condition_EVENT_ANY_MONSTER_DIE_293(context, evt)
	 
	if ScriptLib.GetGroupMonsterCount(context) ~= 0 then
		return false
	end
	
	return true
end

 
function action_EVENT_ANY_MONSTER_DIE_293(context, evt)
	 
	if 0 ~= ScriptLib.ChangeGroupGadget(context, { config_id = 2121, state = GadgetState.Default }) then
		return -1
	end
	
	return 0
end
