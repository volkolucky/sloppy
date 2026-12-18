 
 
 
 
 

 
monsters = {
	{ config_id = 187, monster_id = 20011001, pos = { x = 2119.2, y = 211.6, z = -31.7 }, rot = { x = 0.0, y = 0.0, z = 0.0 }, level = 20, drop_id = 303005, disableWander = true },
	{ config_id = 188, monster_id = 20011001, pos = { x = 2112.7, y = 210.6, z = -36.0 }, rot = { x = 0.0, y = 0.0, z = 0.0 }, level = 20, drop_id = 303005, disableWander = true }
}

 
npcs = {
}

 
gadgets = {
	{ config_id = 411, gadget_id = 70500000, pos = { x = 2117.5, y = 211.3, z = -35.0 }, rot = { x = 0.0, y = 213.8, z = 0.0 }, level = 1, point_type = 3007 },
	{ config_id = 412, gadget_id = 70500000, pos = { x = 2115.9, y = 211.5, z = -32.0 }, rot = { x = 0.0, y = 79.9, z = 0.0 }, level = 1, point_type = 3007 },
	{ config_id = 413, gadget_id = 70500000, pos = { x = 2113.3, y = 210.9, z = -34.8 }, rot = { x = 0.0, y = 246.4, z = 0.0 }, level = 1, point_type = 3007 },
	{ config_id = 637, gadget_id = 70210021, pos = { x = 2115.5, y = 211.3, z = -34.0 }, rot = { x = 0.0, y = 285.8, z = 0.0 }, level = 1, chest_drop_id = 403325, isOneoff = true, persistent = true }
}

 
regions = {
	{ config_id = 58, shape = RegionShape.SPHERE, radius = 5, pos = { x = 2115.7, y = 210.2, z = -32.4 } },
	{ config_id = 144, shape = RegionShape.SPHERE, radius = 5, pos = { x = 2115.3, y = 211.4, z = -33.5 } }
}

 
triggers = {
	{ name = "ENTER_REGION_58", event = EventType.EVENT_ENTER_REGION, source = "", condition = "condition_EVENT_ENTER_REGION_58", action = "action_EVENT_ENTER_REGION_58", tlog_tag = "风龙_115_伏击_触发" },
	{ name = "ANY_MONSTER_DIE_144", event = EventType.EVENT_ANY_MONSTER_DIE, source = "", condition = "condition_EVENT_ANY_MONSTER_DIE_144", action = "action_EVENT_ANY_MONSTER_DIE_144", tlog_tag = "风龙_115_小灯草宝箱_触发" }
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
		gadgets = { 411, 412, 413 },
		regions = { 58, 144 },
		triggers = { "ENTER_REGION_58", "ANY_MONSTER_DIE_144" },
		rand_weight = 100
	}
}

 
 
 
 
 

 
function condition_EVENT_ENTER_REGION_58(context, evt)
	if evt.param1 ~= 58 then return false end
	
	 
	if ScriptLib.GetRegionEntityCount(context, { region_eid = evt.source_eid, entity_type = EntityType.AVATAR }) < 1 then
		return false
	end
	
	return true
end

 
function action_EVENT_ENTER_REGION_58(context, evt)
	 
	if 0 ~= ScriptLib.CreateMonster(context, { config_id = 187, delay_time = 0 }) then
	  return -1
	end
	
	 
	if 0 ~= ScriptLib.CreateMonster(context, { config_id = 188, delay_time = 1 }) then
	  return -1
	end
	
	return 0
end

 
function condition_EVENT_ANY_MONSTER_DIE_144(context, evt)
	 
	if ScriptLib.GetGroupMonsterCount(context) ~= 0 then
		return false
	end
	
	return true
end

 
function action_EVENT_ANY_MONSTER_DIE_144(context, evt)
	 
	if 0 ~= ScriptLib.CreateGadget(context, { config_id = 637 }) then
	  return -1
	end
	
	return 0
end
