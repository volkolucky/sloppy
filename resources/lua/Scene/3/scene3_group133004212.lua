 
 
 
 
 

 
monsters = {
	{ config_id = 548, monster_id = 20011501, pos = { x = 2493.7, y = 253.7, z = -334.6 }, rot = { x = 0.0, y = 101.2, z = 0.0 }, level = 12, drop_id = 303043 },
	{ config_id = 549, monster_id = 20011401, pos = { x = 2492.5, y = 254.0, z = -332.6 }, rot = { x = 0.0, y = 98.5, z = 0.0 }, level = 12, drop_id = 303043 },
	{ config_id = 550, monster_id = 20011401, pos = { x = 2491.5, y = 254.1, z = -336.0 }, rot = { x = 0.0, y = 80.9, z = 0.0 }, level = 12, drop_id = 303043 }
}

 
npcs = {
}

 
gadgets = {
	{ config_id = 1186, gadget_id = 70210032, pos = { x = 2492.1, y = 254.0, z = -334.2 }, rot = { x = 8.3, y = 108.1, z = 1.9 }, level = 1, chest_drop_id = 403343, isOneoff = true, persistent = true, type = GadgetType.GADGET_WORLD_CHECT }
}

 
regions = {
	{ config_id = 227, shape = RegionShape.SPHERE, radius = 5, pos = { x = 2492.1, y = 254.0, z = -334.0 } },
	{ config_id = 228, shape = RegionShape.SPHERE, radius = 5, pos = { x = 2492.9, y = 253.9, z = -333.7 } }
}

 
triggers = {
	{ name = "ENTER_REGION_227", event = EventType.EVENT_ENTER_REGION, source = "", condition = "condition_EVENT_ENTER_REGION_227", action = "action_EVENT_ENTER_REGION_227" },
	{ name = "ANY_MONSTER_DIE_228", event = EventType.EVENT_ANY_MONSTER_DIE, source = "", condition = "condition_EVENT_ANY_MONSTER_DIE_228", action = "action_EVENT_ANY_MONSTER_DIE_228" }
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
		gadgets = { },
		regions = { 227, 228 },
		triggers = { "ENTER_REGION_227", "ANY_MONSTER_DIE_228" },
		rand_weight = 100
	}
}

 
 
 
 
 

 
function condition_EVENT_ENTER_REGION_227(context, evt)
	if evt.param1 ~= 227 then return false end
	
	 
	if ScriptLib.GetRegionEntityCount(context, { region_eid = evt.source_eid, entity_type = EntityType.AVATAR }) < 1 then
		return false
	end
	
	return true
end

 
function action_EVENT_ENTER_REGION_227(context, evt)
	 
	if 0 ~= ScriptLib.CreateMonster(context, { config_id = 549, delay_time = 0 }) then
	  return -1
	end
	
	 
	if 0 ~= ScriptLib.CreateMonster(context, { config_id = 550, delay_time = 0 }) then
	  return -1
	end
	
	 
	if 0 ~= ScriptLib.CreateMonster(context, { config_id = 548, delay_time = 0 }) then
	  return -1
	end
	
	 
	if 0 ~= ScriptLib.SetGadgetStateByConfigId(context, 1186, GadgetState.ChestLocked) then
			return -1
		end 
	
	return 0
end

 
function condition_EVENT_ANY_MONSTER_DIE_228(context, evt)
	 
	if ScriptLib.GetGroupMonsterCount(context) ~= 0 then
		return false
	end
	
	return true
end

 
function action_EVENT_ANY_MONSTER_DIE_228(context, evt)
	 
	if 0 ~= ScriptLib.ChangeGroupGadget(context, { config_id = 1186, state = GadgetState.Default }) then
		return -1
	end
	
	return 0
end
