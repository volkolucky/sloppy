 
 
 
 
 

 
monsters = {
	{ config_id = 241, monster_id = 21010401, pos = { x = 2748.4, y = 219.7, z = 232.9 }, rot = { x = 0.0, y = 0.0, z = 0.0 }, level = 20, drop_id = 303005, disableWander = true, pose_id = 402 },
	{ config_id = 242, monster_id = 21010401, pos = { x = 2751.5, y = 215.7, z = 250.6 }, rot = { x = 0.0, y = 20.7, z = 0.0 }, level = 20, drop_id = 303005, disableWander = true, pose_id = 402 }
}

 
npcs = {
}

 
gadgets = {
}

 
regions = {
	{ config_id = 182, shape = RegionShape.SPHERE, radius = 5, pos = { x = 2744.4, y = 218.8, z = 228.8 } },
	{ config_id = 268, shape = RegionShape.SPHERE, radius = 15, pos = { x = 2752.9, y = 208.2, z = 236.9 } }
}

 
triggers = {
	{ name = "ANY_MONSTER_DIE_182", event = EventType.EVENT_ANY_MONSTER_DIE, source = "", condition = "condition_EVENT_ANY_MONSTER_DIE_182", action = "action_EVENT_ANY_MONSTER_DIE_182", tlog_tag = "风龙_149_大营地3_成功" },
	{ name = "ENTER_REGION_268", event = EventType.EVENT_ENTER_REGION, source = "", condition = "condition_EVENT_ENTER_REGION_268", action = "", tlog_tag = "风龙_149_大营地3_触发" }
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
		 
		 
		monsters = { 241, 242 },
		gadgets = { },
		regions = { 182, 268 },
		triggers = { "ANY_MONSTER_DIE_182", "ENTER_REGION_268" },
		rand_weight = 100
	}
}

 
 
 
 
 

 
function condition_EVENT_ANY_MONSTER_DIE_182(context, evt)
	 
	if ScriptLib.GetGroupMonsterCount(context) ~= 0 then
		return false
	end
	
	return true
end

 
function action_EVENT_ANY_MONSTER_DIE_182(context, evt)
	 
	if 0 ~= ScriptLib.SetGroupGadgetStateByConfigId(context, 133007180, 517, GadgetState.Default) then
			return -1
		end 
	
	return 0
end

 
function condition_EVENT_ENTER_REGION_268(context, evt)
	if evt.param1 ~= 268 then return false end
	
	 
	if ScriptLib.GetRegionEntityCount(context, { region_eid = evt.source_eid, entity_type = EntityType.AVATAR }) < 1 then
		return false
	end
	
	return true
end

 
