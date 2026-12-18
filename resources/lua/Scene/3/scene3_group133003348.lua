 
 
 
 
 

 
monsters = {
	{ config_id = 1104, monster_id = 20011201, pos = { x = 2070.4, y = 224.3, z = -1585.1 }, rot = { x = 0.0, y = 0.0, z = 0.0 }, level = 5, drop_id = 303041 },
	{ config_id = 1105, monster_id = 20011201, pos = { x = 2065.5, y = 224.1, z = -1586.2 }, rot = { x = 0.0, y = 0.0, z = 0.0 }, level = 5, drop_id = 303041 }
}

 
npcs = {
}

 
gadgets = {
}

 
regions = {
	{ config_id = 284, shape = RegionShape.SPHERE, radius = 5, pos = { x = 2068.5, y = 224.2, z = -1585.7 } }
}

 
triggers = {
	{ name = "ENTER_REGION_284", event = EventType.EVENT_ENTER_REGION, source = "", condition = "condition_EVENT_ENTER_REGION_284", action = "action_EVENT_ENTER_REGION_284" }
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
		regions = { 284 },
		triggers = { "ENTER_REGION_284" },
		rand_weight = 100
	}
}

 
 
 
 
 

 
function condition_EVENT_ENTER_REGION_284(context, evt)
	if evt.param1 ~= 284 then return false end
	
	 
	if ScriptLib.GetRegionEntityCount(context, { region_eid = evt.source_eid, entity_type = EntityType.AVATAR }) < 1 then
		return false
	end
	
	return true
end

 
function action_EVENT_ENTER_REGION_284(context, evt)
	 
	if 0 ~= ScriptLib.CreateMonster(context, { config_id = 1104, delay_time = 0 }) then
	  return -1
	end
	
	 
	if 0 ~= ScriptLib.CreateMonster(context, { config_id = 1105, delay_time = 0 }) then
	  return -1
	end
	
	return 0
end
