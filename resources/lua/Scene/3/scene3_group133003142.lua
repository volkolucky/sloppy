 
 
 
 
 

 
monsters = {
	{ config_id = 581, monster_id = 20011401, pos = { x = 2232.2, y = 235.2, z = -1357.2 }, rot = { x = 0.0, y = 0.0, z = 0.0 }, level = 7, drop_id = 200601, disableWander = true, affix = { 1901 }, isElite = true }
}

 
npcs = {
}

 
gadgets = {
}

 
regions = {
	{ config_id = 118, shape = RegionShape.SPHERE, radius = 10.6, pos = { x = 2232.6, y = 234.4, z = -1355.7 } }
}

 
triggers = {
	{ name = "ENTER_REGION_118", event = EventType.EVENT_ENTER_REGION, source = "", condition = "condition_EVENT_ENTER_REGION_118", action = "action_EVENT_ENTER_REGION_118" }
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
		regions = { 118 },
		triggers = { "ENTER_REGION_118" },
		rand_weight = 100
	}
}

 
 
 
 
 

 
function condition_EVENT_ENTER_REGION_118(context, evt)
	if evt.param1 ~= 118 then return false end
	
	 
	if ScriptLib.GetRegionEntityCount(context, { region_eid = evt.source_eid, entity_type = EntityType.AVATAR }) < 1 then
		return false
	end
	
	return true
end

 
function action_EVENT_ENTER_REGION_118(context, evt)
	 
	if 0 ~= ScriptLib.CreateMonster(context, { config_id = 581, delay_time = 0 }) then
	  return -1
	end
	
	return 0
end
