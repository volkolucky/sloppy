 
 
 
 
 

 
monsters = {
	{ config_id = 782, monster_id = 28020201, pos = { x = 2216.4, y = 207.2, z = -1111.5 }, rot = { x = 0.0, y = 0.0, z = 0.0 }, level = 0 },
	{ config_id = 807, monster_id = 20011201, pos = { x = 2212.7, y = 212.7, z = -1115.2 }, rot = { x = 0.0, y = 36.8, z = 0.0 }, level = 5, drop_id = 303041, disableWander = true },
	{ config_id = 808, monster_id = 20011201, pos = { x = 2214.3, y = 209.1, z = -1108.9 }, rot = { x = 0.0, y = 92.6, z = 0.0 }, level = 5, drop_id = 303041, disableWander = true }
}

 
npcs = {
}

 
gadgets = {
}

 
regions = {
	{ config_id = 163, shape = RegionShape.SPHERE, radius = 3, pos = { x = 2214.0, y = 207.6, z = -1112.8 } }
}

 
triggers = {
	{ name = "ENTER_REGION_163", event = EventType.EVENT_ENTER_REGION, source = "", condition = "condition_EVENT_ENTER_REGION_163", action = "action_EVENT_ENTER_REGION_163" }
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
		 
		 
		monsters = { 782 },
		gadgets = { },
		regions = { 163 },
		triggers = { "ENTER_REGION_163" },
		rand_weight = 100
	}
}

 
 
 
 
 

 
function condition_EVENT_ENTER_REGION_163(context, evt)
	if evt.param1 ~= 163 then return false end
	
	 
	if ScriptLib.GetRegionEntityCount(context, { region_eid = evt.source_eid, entity_type = EntityType.AVATAR }) < 1 then
		return false
	end
	
	return true
end

 
function action_EVENT_ENTER_REGION_163(context, evt)
	 
	if 0 ~= ScriptLib.CreateMonster(context, { config_id = 807, delay_time = 0 }) then
	  return -1
	end
	
	 
	if 0 ~= ScriptLib.CreateMonster(context, { config_id = 808, delay_time = 0 }) then
	  return -1
	end
	
	return 0
end
