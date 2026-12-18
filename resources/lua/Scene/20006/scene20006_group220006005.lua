 
 
 
 
 

 
monsters = {
	{ config_id = 22, monster_id = 21010201, pos = { x = 186.1, y = 57.0, z = 386.4 }, rot = { x = 0.0, y = 31.5, z = 0.0 }, level = 1, disableWander = true },
	{ config_id = 23, monster_id = 21010201, pos = { x = 197.0, y = 57.0, z = 386.4 }, rot = { x = 0.0, y = 323.6, z = 0.0 }, level = 1, disableWander = true },
	{ config_id = 42, monster_id = 21020201, pos = { x = 191.7, y = 57.0, z = 389.1 }, rot = { x = 0.0, y = 0.0, z = 0.0 }, level = 3, disableWander = true },
	{ config_id = 61, monster_id = 21010701, pos = { x = 181.7, y = 57.0, z = 378.6 }, rot = { x = 0.0, y = 87.2, z = 0.0 }, level = 1, disableWander = true },
	{ config_id = 68, monster_id = 21010501, pos = { x = 183.0, y = 57.0, z = 383.4 }, rot = { x = 0.0, y = 36.7, z = 0.0 }, level = 1, disableWander = true },
	{ config_id = 69, monster_id = 21010501, pos = { x = 183.4, y = 57.0, z = 388.6 }, rot = { x = 0.0, y = 152.3, z = 0.0 }, level = 1, disableWander = true },
	{ config_id = 70, monster_id = 21010501, pos = { x = 182.9, y = 57.0, z = 381.2 }, rot = { x = 0.0, y = 33.5, z = 0.0 }, level = 1, disableWander = true },
	{ config_id = 91, monster_id = 20011201, pos = { x = 179.3, y = 57.0, z = 370.3 }, rot = { x = 0.0, y = 0.0, z = 0.0 }, level = 1 },
	{ config_id = 92, monster_id = 20011201, pos = { x = 204.5, y = 57.0, z = 370.0 }, rot = { x = 0.0, y = 0.0, z = 0.0 }, level = 1 },
	{ config_id = 93, monster_id = 20011201, pos = { x = 204.4, y = 57.0, z = 379.4 }, rot = { x = 0.0, y = 0.0, z = 0.0 }, level = 1 },
	{ config_id = 94, monster_id = 20011201, pos = { x = 179.2, y = 57.0, z = 379.2 }, rot = { x = 0.0, y = 0.0, z = 0.0 }, level = 1 }
}

 
npcs = {
}

 
gadgets = {
	{ config_id = 54, gadget_id = 70210031, pos = { x = 191.5, y = 57.1, z = 382.6 }, rot = { x = 0.0, y = 180.8, z = 0.0 }, level = 1, chest_drop_id = 1000702, showcutscene = true },
	{ config_id = 83, gadget_id = 70220005, pos = { x = 181.7, y = 57.0, z = 382.1 }, rot = { x = 0.0, y = 7.7, z = 0.0 }, level = 1 }
}

 
regions = {
	{ config_id = 9, shape = RegionShape.SPHERE, radius = 5, pos = { x = 143.8, y = 16.3, z = 378.5 } },
	{ config_id = 12, shape = RegionShape.SPHERE, radius = 28.1, pos = { x = 190.8, y = 57.1, z = 383.8 } },
	{ config_id = 53, shape = RegionShape.SPHERE, radius = 5, pos = { x = 193.5, y = 57.0, z = 383.2 } }
}

 
triggers = {
	{ name = "DUNGEON_SETTLE_9", event = EventType.EVENT_DUNGEON_SETTLE, source = "", condition = "condition_EVENT_DUNGEON_SETTLE_9", action = "action_EVENT_DUNGEON_SETTLE_9" },
	{ name = "ANY_MONSTER_DIE_12", event = EventType.EVENT_ANY_MONSTER_DIE, source = "", condition = "condition_EVENT_ANY_MONSTER_DIE_12", action = "action_EVENT_ANY_MONSTER_DIE_12" },
	{ name = "ANY_MONSTER_DIE_53", event = EventType.EVENT_ANY_MONSTER_DIE, source = "", condition = "condition_EVENT_ANY_MONSTER_DIE_53", action = "action_EVENT_ANY_MONSTER_DIE_53", trigger_count = 0 }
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
		 
		 
		monsters = { 22, 23, 42, 61, 68, 69, 70 },
		gadgets = { 83 },
		regions = { 9, 12, 53 },
		triggers = { "DUNGEON_SETTLE_9", "ANY_MONSTER_DIE_12", "ANY_MONSTER_DIE_53" },
		rand_weight = 100
	}
}

 
 
 
 
 

 
function condition_EVENT_DUNGEON_SETTLE_9(context, evt)
	 
	if 1 ~= evt.param1 then
		return false
	end
	
	return true
end

 
function action_EVENT_DUNGEON_SETTLE_9(context, evt)
	 
	if 0 ~= ScriptLib.CreateGadget(context, { config_id = 54 }) then
		return -1
	end
	
	return 0
end

 
function condition_EVENT_ANY_MONSTER_DIE_12(context, evt)
	 
	if ScriptLib.GetGroupMonsterCount(context) ~= 2 then
		return false
	end
	
	return true
end

 
function action_EVENT_ANY_MONSTER_DIE_12(context, evt)
	 
	if 0 ~= ScriptLib.CreateMonster(context, { config_id = 91, delay_time = 0 }) then
	  return -1
	end
	
	 
	if 0 ~= ScriptLib.CreateMonster(context, { config_id = 92, delay_time = 0 }) then
	  return -1
	end
	
	 
	if 0 ~= ScriptLib.CreateMonster(context, { config_id = 93, delay_time = 0 }) then
	  return -1
	end
	
	 
	if 0 ~= ScriptLib.CreateMonster(context, { config_id = 94, delay_time = 0 }) then
	  return -1
	end
	
	 
	if 0 ~= ScriptLib.ShowReminder(context, 1019001) then
		return -1
	end
	
	return 0
end

 
function condition_EVENT_ANY_MONSTER_DIE_53(context, evt)
	 
	if evt.type == EventType.EVENT_ANY_MONSTER_DIE and evt.param1 == 42 then
		return true
	end
	
	return false
end

 
function action_EVENT_ANY_MONSTER_DIE_53(context, evt)
	 
		if 0 ~= ScriptLib.KillGroupEntity(context, { group_id = 220006005, kill_policy = GroupKillPolicy.GROUP_KILL_MONSTER }) then
			return -1
		end
		
	
	return 0
end
