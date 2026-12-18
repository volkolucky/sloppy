 
 
 
 
 

group = {}

variables = 
{
	 
	var_MONSTER_NUM = null,
	 
	trigger_WAIT_MONSTER_DIE = null,
	trigger_WAIT_MONSTER_NUM_ZERO = null,
}

group.create_all_variables = function(context)
	variables.var_MONSTER_NUM = ScriptLib.CreateVariable(context, "int", 3)  
end

 
 
 
 
 

group.create_all_entities = function(context)
	group.create_all_monsters(context)
	group.create_all_regions(context)
end

group.create_all_monsters = function(context)
	 
	 
	 
	 
	ScriptLib.CreateMonster(context, { id = 100001, level = 10, pos = {x = 0, y = 0, z = 10}, rot = { x = 0, y = 0, z = 0 } })
end


group.create_all_regions = function(context)
	 
	 
end


 
 
 
 
 

group.create_all_triggers = function(context)
	 
	 
	 
	 
	variables.trigger_WAIT_MONSTER_DIE = ScriptLib.CreateGroupTrigger()
end


group.trigger_conditions_WAIT_MONSTER_DIE = function(context)
	 
	if ScriptLib.GetMonsterID(evt.source) == 100001 then
		return true
	end
	return false
end


group.trigger_actions_WAIT_MONSTER_DIE = function(context)
	 
	ScriptLib.SetVariableValue(var_MONSTER_NUM, ScriptLib.GetVariableValue(var_MONSTER_NUM) - 1)
end


group.trigger_conditions_WAIT_MONSTER_NUM_ZERO = function(context)
	 
	if ScriptLib.GetVariableValue(evt.var_MONSTER_NUM) == 0 then
		return true
	end
	return false
end


group.trigger_actions_WAIT_MONSTER_NUM_ZERO = function(context)
	 
	ScriptLib.CreateChest(context, {id = 10002})  
end

 
 
 
 
 
group.init = function(context)
	group.create_all_entities(context)
	group.create_all_triggers(context)
	return 0
end