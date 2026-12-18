 
 
 
 
 

 
monsters = {
	{ config_id = 828, monster_id = 20010901, pos = { x = 2390.2, y = 260.5, z = -1243.9 }, rot = { x = 0.0, y = 0.0, z = 0.0 }, level = 8 }
}

 
npcs = {
}

 
gadgets = {
}

 
regions = {
	{ config_id = 167, shape = RegionShape.SPHERE, radius = 5, pos = { x = 2389.8, y = 260.5, z = -1243.6 } }
}

 
triggers = {
	{ name = "ENTER_REGION_167", event = EventType.EVENT_ENTER_REGION, source = "", condition = "condition_EVENT_ENTER_REGION_167", action = "action_EVENT_ENTER_REGION_167" }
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
		regions = { 167 },
		triggers = { "ENTER_REGION_167" },
		rand_weight = 100
	}
}

 
 
 
 
 

 
function condition_EVENT_ENTER_REGION_167(context, evt)
	if evt.param1 ~= 167 then return false end
	
	 
	if ScriptLib.GetRegionEntityCount(context, { region_eid = evt.source_eid, entity_type = EntityType.AVATAR }) < 1 then
		return false
	end
	
	return true
end

 
function action_EVENT_ENTER_REGION_167(context, evt)
	 
	if 0 ~= ScriptLib.CreateMonster(context, { config_id = 828, delay_time = 0 }) then
	  return -1
	end
	
	return 0
end
