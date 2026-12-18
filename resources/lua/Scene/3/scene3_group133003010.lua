 
 
 
 
 

 
monsters = {
	{ config_id = 191, monster_id = 20011201, pos = { x = 2540.7, y = 259.5, z = -1580.7 }, rot = { x = 0.0, y = 280.1, z = 0.0 }, level = 10, drop_id = 303041, ban_excel_drop = true },
	{ config_id = 192, monster_id = 20011201, pos = { x = 2547.5, y = 260.8, z = -1572.9 }, rot = { x = 0.0, y = 67.5, z = 0.0 }, level = 10, drop_id = 303041, ban_excel_drop = true },
	{ config_id = 193, monster_id = 20011201, pos = { x = 2547.4, y = 257.3, z = -1582.8 }, rot = { x = 0.0, y = 340.3, z = 0.0 }, level = 10, drop_id = 303041, ban_excel_drop = true }
}

 
npcs = {
}

 
gadgets = {
}

 
regions = {
	{ config_id = 10, shape = RegionShape.SPHERE, radius = 12.9, pos = { x = 2543.3, y = 254.4, z = -1580.9 } }
}

 
triggers = {
	{ name = "ENTER_REGION_10", event = EventType.EVENT_ENTER_REGION, source = "", condition = "condition_EVENT_ENTER_REGION_10", action = "action_EVENT_ENTER_REGION_10" }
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
		regions = { 10 },
		triggers = { "ENTER_REGION_10" },
		rand_weight = 100
	}
}

 
 
 
 
 

 
function condition_EVENT_ENTER_REGION_10(context, evt)
	if evt.param1 ~= 10 then return false end
	
	 
	if ScriptLib.GetRegionEntityCount(context, { region_eid = evt.source_eid, entity_type = EntityType.AVATAR }) < 1 then
		return false
	end
	
	return true
end

 
function action_EVENT_ENTER_REGION_10(context, evt)
	 
	if 0 ~= ScriptLib.CreateMonster(context, { config_id = 191, delay_time = 0 }) then
	  return -1
	end
	
	 
	if 0 ~= ScriptLib.CreateMonster(context, { config_id = 192, delay_time = 0 }) then
	  return -1
	end
	
	 
	if 0 ~= ScriptLib.CreateMonster(context, { config_id = 193, delay_time = 0 }) then
	  return -1
	end
	
	return 0
end
