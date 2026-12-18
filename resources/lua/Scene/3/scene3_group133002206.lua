 
 
 
 
 

 
monsters = {
	{ config_id = 607, monster_id = 20011101, pos = { x = 1726.5, y = 231.3, z = -630.7 }, rot = { x = 0.0, y = 170.6, z = 0.0 }, level = 9, drop_id = 101022, disableWander = true }
}

 
npcs = {
}

 
gadgets = {
}

 
regions = {
	{ config_id = 208, shape = RegionShape.SPHERE, radius = 5, pos = { x = 1727.3, y = 231.3, z = -635.4 } }
}

 
triggers = {
	{ name = "ENTER_REGION_208", event = EventType.EVENT_ENTER_REGION, source = "", condition = "condition_EVENT_ENTER_REGION_208", action = "action_EVENT_ENTER_REGION_208" }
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
		regions = { 208 },
		triggers = { "ENTER_REGION_208" },
		rand_weight = 100
	}
}

 
 
 
 
 

 
function condition_EVENT_ENTER_REGION_208(context, evt)
	if evt.param1 ~= 208 then return false end
	
	 
	if ScriptLib.GetRegionEntityCount(context, { region_eid = evt.source_eid, entity_type = EntityType.AVATAR }) < 1 then
		return false
	end
	
	 
	if ScriptLib.GetGroupMonsterCountByGroupId(context, 133002077) ~= 0 then
		return false
	end
	
	return true
end

 
function action_EVENT_ENTER_REGION_208(context, evt)
	 
	if 0 ~= ScriptLib.CreateMonster(context, { config_id = 607, delay_time = 0 }) then
	  return -1
	end
	
	return 0
end
