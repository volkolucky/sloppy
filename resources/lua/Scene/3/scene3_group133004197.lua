 
 
 
 
 

 
monsters = {
	{ config_id = 524, monster_id = 20011501, pos = { x = 2724.8, y = 252.0, z = -347.4 }, rot = { x = 0.0, y = 276.3, z = 0.0 }, level = 12, drop_id = 303043 },
	{ config_id = 525, monster_id = 20011401, pos = { x = 2725.5, y = 252.0, z = -348.8 }, rot = { x = 0.0, y = 287.5, z = 0.0 }, level = 12, drop_id = 303043 },
	{ config_id = 526, monster_id = 20011401, pos = { x = 2725.9, y = 251.9, z = -345.7 }, rot = { x = 0.0, y = 271.1, z = 0.0 }, level = 12, drop_id = 303043 }
}

 
npcs = {
}

 
gadgets = {
	{ config_id = 1144, gadget_id = 70210032, pos = { x = 2726.2, y = 252.0, z = -347.4 }, rot = { x = 0.0, y = 273.2, z = 0.0 }, level = 1, chest_drop_id = 403343, isOneoff = true, persistent = true, type = GadgetType.GADGET_WORLD_CHECT }
}

 
regions = {
	{ config_id = 216, shape = RegionShape.SPHERE, radius = 5, pos = { x = 2726.5, y = 251.9, z = -347.6 } },
	{ config_id = 217, shape = RegionShape.SPHERE, radius = 5, pos = { x = 2727.0, y = 252.0, z = -349.0 } }
}

 
triggers = {
	{ name = "ENTER_REGION_216", event = EventType.EVENT_ENTER_REGION, source = "", condition = "condition_EVENT_ENTER_REGION_216", action = "action_EVENT_ENTER_REGION_216" },
	{ name = "ANY_MONSTER_DIE_217", event = EventType.EVENT_ANY_MONSTER_DIE, source = "", condition = "condition_EVENT_ANY_MONSTER_DIE_217", action = "action_EVENT_ANY_MONSTER_DIE_217" }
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
		gadgets = { 1144 },
		regions = { 216, 217 },
		triggers = { "ENTER_REGION_216", "ANY_MONSTER_DIE_217" },
		rand_weight = 100
	}
}

 
 
 
 
 

 
function condition_EVENT_ENTER_REGION_216(context, evt)
	if evt.param1 ~= 216 then return false end
	
	 
	if ScriptLib.GetRegionEntityCount(context, { region_eid = evt.source_eid, entity_type = EntityType.AVATAR }) < 1 then
		return false
	end
	
	return true
end

 
function action_EVENT_ENTER_REGION_216(context, evt)
	 
	if 0 ~= ScriptLib.CreateMonster(context, { config_id = 525, delay_time = 0 }) then
	  return -1
	end
	
	 
	if 0 ~= ScriptLib.CreateMonster(context, { config_id = 526, delay_time = 0 }) then
	  return -1
	end
	
	 
	if 0 ~= ScriptLib.CreateMonster(context, { config_id = 524, delay_time = 0 }) then
	  return -1
	end
	
	 
	if 0 ~= ScriptLib.SetGadgetStateByConfigId(context, 1144, GadgetState.ChestLocked) then
			return -1
		end 
	
	return 0
end

 
function condition_EVENT_ANY_MONSTER_DIE_217(context, evt)
	 
	if ScriptLib.GetGroupMonsterCount(context) ~= 0 then
		return false
	end
	
	return true
end

 
function action_EVENT_ANY_MONSTER_DIE_217(context, evt)
	 
	if 0 ~= ScriptLib.ChangeGroupGadget(context, { config_id = 1144, state = GadgetState.Default }) then
		return -1
	end
	
	return 0
end
