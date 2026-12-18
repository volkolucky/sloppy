 
 
 
 
 

 
monsters = {
	{ config_id = 68, monster_id = 20011201, pos = { x = 2935.9, y = 213.7, z = 179.6 }, rot = { x = 0.0, y = 266.3, z = 0.0 }, level = 20, drop_id = 303005 },
	{ config_id = 69, monster_id = 20010501, pos = { x = 2931.6, y = 212.9, z = 178.2 }, rot = { x = 0.0, y = 250.6, z = 0.0 }, level = 20, drop_id = 303005 },
	{ config_id = 132, monster_id = 20011201, pos = { x = 2933.8, y = 213.9, z = 174.9 }, rot = { x = 0.0, y = 266.3, z = 0.0 }, level = 20, drop_id = 303005 }
}

 
npcs = {
}

 
gadgets = {
	{ config_id = 173, gadget_id = 70210022, pos = { x = 2933.5, y = 213.5, z = 177.4 }, rot = { x = 0.0, y = 308.3, z = 0.0 }, level = 1, chest_drop_id = 403325, state = GadgetState.ChestLocked, isOneoff = true, persistent = true },
	{ config_id = 426, gadget_id = 70500000, pos = { x = 2935.1, y = 213.8, z = 176.2 }, rot = { x = 0.0, y = 86.1, z = 0.0 }, level = 1, point_type = 3007 },
	{ config_id = 427, gadget_id = 70500000, pos = { x = 2932.2, y = 213.5, z = 176.6 }, rot = { x = 0.0, y = 9.1, z = 0.0 }, level = 1, point_type = 3007 },
	{ config_id = 428, gadget_id = 70500000, pos = { x = 2933.6, y = 213.3, z = 179.0 }, rot = { x = 0.0, y = 289.3, z = 0.0 }, level = 1, point_type = 3007 }
}

 
regions = {
	{ config_id = 40, shape = RegionShape.SPHERE, radius = 5, pos = { x = 2933.5, y = 213.7, z = 177.4 } },
	{ config_id = 87, shape = RegionShape.SPHERE, radius = 5, pos = { x = 2933.8, y = 213.7, z = 177.8 } }
}

 
triggers = {
	{ name = "GATHER_40", event = EventType.EVENT_GATHER, source = "", condition = "", action = "action_EVENT_GATHER_40", tlog_tag = "风龙_34_伏击_开始" },
	{ name = "ANY_MONSTER_DIE_87", event = EventType.EVENT_ANY_MONSTER_DIE, source = "", condition = "condition_EVENT_ANY_MONSTER_DIE_87", action = "action_EVENT_ANY_MONSTER_DIE_87", tlog_tag = "风龙_34_伏击_成功" }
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
		 
		 
		monsters = { },
		gadgets = { 426, 427, 428 },
		regions = { 40, 87 },
		triggers = { "GATHER_40", "ANY_MONSTER_DIE_87" },
		rand_weight = 100
	}
}

 
 
 
 
 

 

 
function action_EVENT_GATHER_40(context, evt)
	 
	if 0 ~= ScriptLib.CreateMonster(context, { config_id = 132, delay_time = 0 }) then
	  return -1
	end
	
	 
	if 0 ~= ScriptLib.CreateMonster(context, { config_id = 68, delay_time = 0 }) then
	  return -1
	end
	
	 
	if 0 ~= ScriptLib.CreateMonster(context, { config_id = 69, delay_time = 0 }) then
	  return -1
	end
	
	 
	if 0 ~= ScriptLib.CreateGadget(context, { config_id = 173 }) then
	  return -1
	end
	
	 
	if 0 ~= ScriptLib.SetGadgetStateByConfigId(context, 173, GadgetState.ChestLocked) then
			return -1
		end 
	
	return 0
end

 
function condition_EVENT_ANY_MONSTER_DIE_87(context, evt)
	 
	if ScriptLib.GetGroupMonsterCount(context) ~= 0 then
		return false
	end
	
	return true
end

 
function action_EVENT_ANY_MONSTER_DIE_87(context, evt)
	 
	if 0 ~= ScriptLib.SetGadgetStateByConfigId(context, 173, GadgetState.Default) then
			return -1
		end 
	
	return 0
end
