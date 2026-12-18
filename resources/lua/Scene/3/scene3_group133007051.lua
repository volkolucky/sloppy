 
 
 
 
 

 
monsters = {
	{ config_id = 89, monster_id = 20010301, pos = { x = 2959.3, y = 221.9, z = 303.9 }, rot = { x = 0.0, y = 0.0, z = 0.0 }, level = 20, drop_id = 303005 },
	{ config_id = 90, monster_id = 20010301, pos = { x = 2951.8, y = 222.6, z = 308.9 }, rot = { x = 0.0, y = 0.0, z = 0.0 }, level = 20, drop_id = 303005 }
}

 
npcs = {
}

 
gadgets = {
}

 
regions = {
	{ config_id = 26, shape = RegionShape.SPHERE, radius = 12, pos = { x = 2951.0, y = 221.6, z = 305.1 } }
}

 
triggers = {
	{ name = "ENTER_REGION_26", event = EventType.EVENT_ENTER_REGION, source = "", condition = "condition_EVENT_ENTER_REGION_26", action = "action_EVENT_ENTER_REGION_26", tlog_tag = "风龙_51_伏击_触发" }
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
		regions = { 26 },
		triggers = { "ENTER_REGION_26" },
		rand_weight = 100
	}
}

 
 
 
 
 

 
function condition_EVENT_ENTER_REGION_26(context, evt)
	if evt.param1 ~= 26 then return false end
	
	 
	if ScriptLib.GetRegionEntityCount(context, { region_eid = evt.source_eid, entity_type = EntityType.AVATAR }) < 1 then
		return false
	end
	
	return true
end

 
function action_EVENT_ENTER_REGION_26(context, evt)
	 
	if 0 ~= ScriptLib.CreateMonster(context, { config_id = 89, delay_time = 0 }) then
	  return -1
	end
	
	 
	if 0 ~= ScriptLib.CreateMonster(context, { config_id = 90, delay_time = 1 }) then
	  return -1
	end
	
	return 0
end
