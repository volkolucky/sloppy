 
 
 
 
 

 
monsters = {
	{ config_id = 189, monster_id = 20010301, pos = { x = 2237.7, y = 211.3, z = -74.8 }, rot = { x = 0.0, y = 0.0, z = 0.0 }, level = 20, drop_id = 303005, disableWander = true },
	{ config_id = 190, monster_id = 20010301, pos = { x = 2235.2, y = 211.2, z = -74.1 }, rot = { x = 0.0, y = 0.0, z = 0.0 }, level = 20, drop_id = 303005, disableWander = true }
}

 
npcs = {
}

 
gadgets = {
}

 
regions = {
	{ config_id = 59, shape = RegionShape.SPHERE, radius = 10, pos = { x = 2239.0, y = 213.7, z = -76.2 } }
}

 
triggers = {
	{ name = "ENTER_REGION_59", event = EventType.EVENT_ENTER_REGION, source = "", condition = "condition_EVENT_ENTER_REGION_59", action = "action_EVENT_ENTER_REGION_59", tlog_tag = "风龙_116_伏击_触发" }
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
		regions = { 59 },
		triggers = { "ENTER_REGION_59" },
		rand_weight = 100
	}
}

 
 
 
 
 

 
function condition_EVENT_ENTER_REGION_59(context, evt)
	if evt.param1 ~= 59 then return false end
	
	 
	if ScriptLib.GetRegionEntityCount(context, { region_eid = evt.source_eid, entity_type = EntityType.AVATAR }) < 1 then
		return false
	end
	
	return true
end

 
function action_EVENT_ENTER_REGION_59(context, evt)
	 
	if 0 ~= ScriptLib.CreateMonster(context, { config_id = 189, delay_time = 0 }) then
	  return -1
	end
	
	 
	if 0 ~= ScriptLib.CreateMonster(context, { config_id = 190, delay_time = 1 }) then
	  return -1
	end
	
	return 0
end
