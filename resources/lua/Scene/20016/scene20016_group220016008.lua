 
 
 
 
 

 
monsters = {
	{ config_id = 9, monster_id = 23040101, pos = { x = 343.3, y = -18.4, z = 317.3 }, rot = { x = 0.0, y = 0.0, z = 0.0 }, level = 0, disableWander = true, pose_id = 101 },
	{ config_id = 22, monster_id = 23040101, pos = { x = 342.6, y = -19.3, z = 330.7 }, rot = { x = 0.0, y = 0.0, z = 0.0 }, level = 0, affix = { 1001 }, isElite = true, pose_id = 100 }
}

 
npcs = {
}

 
gadgets = {
}

 
regions = {
	{ config_id = 11, shape = RegionShape.SPHERE, radius = 5, pos = { x = 342.7, y = -19.3, z = 340.6 } },
	{ config_id = 12, shape = RegionShape.SPHERE, radius = 5, pos = { x = 336.7, y = -19.3, z = 335.1 } }
}

 
triggers = {
	{ name = "SPECIFIC_MONSTER_HP_CHANGE_11", event = EventType.EVENT_SPECIFIC_MONSTER_HP_CHANGE, source = "22", condition = "condition_EVENT_SPECIFIC_MONSTER_HP_CHANGE_11", action = "action_EVENT_SPECIFIC_MONSTER_HP_CHANGE_11" },
	{ name = "ANY_MONSTER_DIE_12", event = EventType.EVENT_ANY_MONSTER_DIE, source = "", condition = "condition_EVENT_ANY_MONSTER_DIE_12", action = "action_EVENT_ANY_MONSTER_DIE_12" }
}

 
variables = {
}

 
 
 
 
 

 
init_config = {
	suite = 1,
	rand_suite = false,
	npcs = { }
}

 
 
 
 
 

suites = {
	{
		 
		 
		monsters = { 9 },
		gadgets = { },
		regions = { 11, 12 },
		triggers = { "SPECIFIC_MONSTER_HP_CHANGE_11", "ANY_MONSTER_DIE_12" },
		rand_weight = 100
	},
	{
		 
		 
		monsters = { 22 },
		gadgets = { },
		regions = { 11, 12 },
		triggers = { "SPECIFIC_MONSTER_HP_CHANGE_11", "ANY_MONSTER_DIE_12" },
		rand_weight = 100
	}
}

 
 
 
 
 

 
function condition_EVENT_SPECIFIC_MONSTER_HP_CHANGE_11(context, evt)
	  
	if evt.type ~= EventType.EVENT_SPECIFIC_MONSTER_HP_CHANGE or evt.param3 > 75 then
		return false
	end
	
	return true
end

 
function action_EVENT_SPECIFIC_MONSTER_HP_CHANGE_11(context, evt)
		 
		if 0 ~= ScriptLib.RefreshGroup(context, { group_id = 220016006, suite = 1 }) then
			return -1
		end
	
	 
	if 0 ~= ScriptLib.SetGroupGadgetStateByConfigId(context, 220016003, 10, GadgetState.GearStart) then
			return -1
		end 
	
	 
	if 0 ~= ScriptLib.SetGroupGadgetStateByConfigId(context, 220016003, 11, GadgetState.GearStart) then
			return -1
		end 
	
	 
	if 0 ~= ScriptLib.SetMonsterBattleByGroup(context, 1, 18, 220016006) then
	  return -1
	end
	
	 
	if 0 ~= ScriptLib.SetMonsterBattleByGroup(context, 1, 19, 220016006) then
	  return -1
	end
	
	 
	if 0 ~= ScriptLib.SetMonsterBattleByGroup(context, 1, 20, 220016006) then
	  return -1
	end
	
	 
	if 0 ~= ScriptLib.SetMonsterBattleByGroup(context, 1, 21, 220016006) then
	  return -1
	end
	
	return 0
end

 
function condition_EVENT_ANY_MONSTER_DIE_12(context, evt)
	 
	if evt.param1 ~= 22 then
	    return false
	 end
	  
	
	return true
end

 
function action_EVENT_ANY_MONSTER_DIE_12(context, evt)
	 
		if 0 ~= ScriptLib.KillGroupEntity(context, { group_id = 220016006, kill_policy = GroupKillPolicy.GROUP_KILL_MONSTER }) then
			return -1
		end
		
	
	 
	if 0 ~= ScriptLib.CreateGadget(context, { config_id = 40 }) then
		return -1
	end
	
	return 0
end
