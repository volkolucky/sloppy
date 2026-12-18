 
 
 
 
 

 
monsters = {
	{ config_id = 241, monster_id = 28030101, pos = { x = 1928.4, y = 255.9, z = -845.0 }, rot = { x = 0.0, y = 0.0, z = 0.0 }, level = 0, pose_id = 2 },
	{ config_id = 242, monster_id = 28030101, pos = { x = 1930.6, y = 256.5, z = -839.3 }, rot = { x = 0.0, y = 180.6, z = 0.0 }, level = 0, pose_id = 2 },
	{ config_id = 243, monster_id = 28030101, pos = { x = 1931.6, y = 256.6, z = -841.4 }, rot = { x = 0.0, y = 290.1, z = 0.0 }, level = 0, pose_id = 2 },
	{ config_id = 244, monster_id = 20011201, pos = { x = 1933.7, y = 257.0, z = -843.0 }, rot = { x = 0.0, y = 295.4, z = 0.0 }, level = 7, drop_id = 303042 },
	{ config_id = 245, monster_id = 20011201, pos = { x = 1930.0, y = 256.4, z = -838.4 }, rot = { x = 0.0, y = 179.8, z = 0.0 }, level = 7, drop_id = 303042 },
	{ config_id = 246, monster_id = 20011201, pos = { x = 1929.6, y = 256.1, z = -844.8 }, rot = { x = 0.0, y = 0.0, z = 0.0 }, level = 7, drop_id = 303042 }
}

 
npcs = {
}

 
gadgets = {
	{ config_id = 896, gadget_id = 70500000, pos = { x = 1931.6, y = 264.9, z = -840.2 }, rot = { x = 0.0, y = 137.8, z = 0.0 }, level = 1, point_type = 4001001, isOneoff = true }
}

 
regions = {
	{ config_id = 121, shape = RegionShape.SPHERE, radius = 3, pos = { x = 1929.9, y = 256.4, z = -841.9 } }
}

 
triggers = {
	{ name = "ENTER_REGION_121", event = EventType.EVENT_ENTER_REGION, source = "", condition = "condition_EVENT_ENTER_REGION_121", action = "action_EVENT_ENTER_REGION_121" }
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
		 
		 
		monsters = { 241, 242, 243 },
		gadgets = { 896 },
		regions = { 121 },
		triggers = { "ENTER_REGION_121" },
		rand_weight = 100
	}
}

 
 
 
 
 

 
function condition_EVENT_ENTER_REGION_121(context, evt)
	if evt.param1 ~= 121 then return false end
	
	 
	if ScriptLib.GetRegionEntityCount(context, { region_eid = evt.source_eid, entity_type = EntityType.AVATAR }) < 1 then
		return false
	end
	
	return true
end

 
function action_EVENT_ENTER_REGION_121(context, evt)
	 
	if 0 ~= ScriptLib.CreateMonster(context, { config_id = 244, delay_time = 0 }) then
	  return -1
	end
	
	 
	if 0 ~= ScriptLib.CreateMonster(context, { config_id = 245, delay_time = 0 }) then
	  return -1
	end
	
	 
	if 0 ~= ScriptLib.CreateMonster(context, { config_id = 246, delay_time = 0 }) then
	  return -1
	end
	
	return 0
end
