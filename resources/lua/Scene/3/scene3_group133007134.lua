 
 
 
 
 

 
monsters = {
	{ config_id = 212, monster_id = 21030101, pos = { x = 2992.4, y = 211.2, z = 62.2 }, rot = { x = 0.0, y = 216.4, z = 0.0 }, level = 20, drop_id = 303005, disableWander = true },
	{ config_id = 213, monster_id = 21010901, pos = { x = 2991.4, y = 211.1, z = 58.2 }, rot = { x = 0.0, y = 0.0, z = 0.0 }, level = 18, drop_id = 303004, disableWander = true, pose_id = 9003 }
}

 
npcs = {
}

 
gadgets = {
	{ config_id = 458, gadget_id = 70220014, pos = { x = 2993.5, y = 211.2, z = 60.8 }, rot = { x = 0.0, y = 155.4, z = 0.0 }, level = 1 },
	{ config_id = 459, gadget_id = 70220014, pos = { x = 2994.4, y = 211.2, z = 60.3 }, rot = { x = 0.0, y = 128.1, z = 0.0 }, level = 1 },
	{ config_id = 460, gadget_id = 70210022, pos = { x = 2994.1, y = 211.1, z = 59.4 }, rot = { x = 0.0, y = 299.3, z = 0.0 }, level = 1, chest_drop_id = 403105, state = GadgetState.ChestLocked, isOneoff = true, persistent = true },
	{ config_id = 461, gadget_id = 70310006, pos = { x = 2990.9, y = 211.1, z = 60.3 }, rot = { x = 0.0, y = 223.5, z = 0.0 }, level = 1, state = GadgetState.GearStart }
}

 
regions = {
	{ config_id = 74, shape = RegionShape.SPHERE, radius = 5, pos = { x = 2992.2, y = 211.1, z = 60.2 } },
	{ config_id = 264, shape = RegionShape.SPHERE, radius = 5, pos = { x = 2992.5, y = 211.1, z = 59.6 } }
}

 
triggers = {
	{ name = "ANY_MONSTER_DIE_74", event = EventType.EVENT_ANY_MONSTER_DIE, source = "", condition = "condition_EVENT_ANY_MONSTER_DIE_74", action = "action_EVENT_ANY_MONSTER_DIE_74", tlog_tag = "风龙_134_营地_成功" },
	{ name = "ENTER_REGION_264", event = EventType.EVENT_ENTER_REGION, source = "", condition = "condition_EVENT_ENTER_REGION_264", action = "", tlog_tag = "风龙_134_营地_触发" }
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
		 
		 
		monsters = { 212, 213 },
		gadgets = { 458, 459, 460, 461 },
		regions = { 74, 264 },
		triggers = { "ANY_MONSTER_DIE_74", "ENTER_REGION_264" },
		rand_weight = 100
	}
}

 
 
 
 
 

 
function condition_EVENT_ANY_MONSTER_DIE_74(context, evt)
	 
	if ScriptLib.GetGroupMonsterCount(context) ~= 0 then
		return false
	end
	
	return true
end

 
function action_EVENT_ANY_MONSTER_DIE_74(context, evt)
	 
	if 0 ~= ScriptLib.SetGadgetStateByConfigId(context, 460, GadgetState.Default) then
			return -1
		end 
	
	return 0
end

 
function condition_EVENT_ENTER_REGION_264(context, evt)
	if evt.param1 ~= 264 then return false end
	
	 
	if ScriptLib.GetRegionEntityCount(context, { region_eid = evt.source_eid, entity_type = EntityType.AVATAR }) < 1 then
		return false
	end
	
	return true
end

 
