 
 
 
 
 

 
monsters = {
	{ config_id = 44, monster_id = 21010601, pos = { x = 2605.1, y = 180.0, z = 408.6 }, rot = { x = 0.0, y = 84.0, z = 0.0 }, level = 20, drop_id = 303005, disableWander = true, pose_id = 9003 },
	{ config_id = 45, monster_id = 21010701, pos = { x = 2610.3, y = 179.9, z = 412.4 }, rot = { x = 0.0, y = 209.4, z = 0.0 }, level = 20, drop_id = 303005, disableWander = true },
	{ config_id = 46, monster_id = 21010401, pos = { x = 2609.5, y = 179.3, z = 406.2 }, rot = { x = 0.0, y = 338.6, z = 0.0 }, level = 20, drop_id = 303005, disableWander = true, pose_id = 9002 }
}

 
npcs = {
}

 
gadgets = {
	{ config_id = 616, gadget_id = 70310006, pos = { x = 2608.6, y = 179.6, z = 408.6 }, rot = { x = 0.0, y = 133.1, z = 0.0 }, level = 1, state = GadgetState.GearStart },
	{ config_id = 617, gadget_id = 70220013, pos = { x = 2612.6, y = 179.3, z = 409.6 }, rot = { x = 0.0, y = 33.7, z = 0.0 }, level = 1 },
	{ config_id = 618, gadget_id = 70220013, pos = { x = 2613.0, y = 179.5, z = 411.6 }, rot = { x = 0.0, y = 143.0, z = 0.0 }, level = 1 },
	{ config_id = 619, gadget_id = 70210022, pos = { x = 2607.0, y = 180.0, z = 411.5 }, rot = { x = 0.0, y = 154.6, z = 0.0 }, level = 1, chest_drop_id = 403105, state = GadgetState.ChestLocked, isOneoff = true, persistent = true }
}

 
regions = {
	{ config_id = 109, shape = RegionShape.SPHERE, radius = 5, pos = { x = 2609.4, y = 179.7, z = 410.3 } },
	{ config_id = 275, shape = RegionShape.SPHERE, radius = 10, pos = { x = 2608.7, y = 179.8, z = 410.8 } }
}

 
triggers = {
	{ name = "ANY_MONSTER_DIE_109", event = EventType.EVENT_ANY_MONSTER_DIE, source = "", condition = "condition_EVENT_ANY_MONSTER_DIE_109", action = "action_EVENT_ANY_MONSTER_DIE_109", tlog_tag = "风龙_20_营地_成功" },
	{ name = "ENTER_REGION_275", event = EventType.EVENT_ENTER_REGION, source = "", condition = "condition_EVENT_ENTER_REGION_275", action = "", tlog_tag = "风龙_20_营地_触发" }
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
		 
		 
		monsters = { 44, 45, 46 },
		gadgets = { 616, 617, 618, 619 },
		regions = { 109, 275 },
		triggers = { "ANY_MONSTER_DIE_109", "ENTER_REGION_275" },
		rand_weight = 100
	}
}

 
 
 
 
 

 
function condition_EVENT_ANY_MONSTER_DIE_109(context, evt)
	 
	if ScriptLib.GetGroupMonsterCount(context) ~= 0 then
		return false
	end
	
	return true
end

 
function action_EVENT_ANY_MONSTER_DIE_109(context, evt)
	 
	if 0 ~= ScriptLib.SetGadgetStateByConfigId(context, 619, GadgetState.Default) then
			return -1
		end 
	
	return 0
end

 
function condition_EVENT_ENTER_REGION_275(context, evt)
	if evt.param1 ~= 275 then return false end
	
	 
	if ScriptLib.GetRegionEntityCount(context, { region_eid = evt.source_eid, entity_type = EntityType.AVATAR }) < 1 then
		return false
	end
	
	return true
end

 
