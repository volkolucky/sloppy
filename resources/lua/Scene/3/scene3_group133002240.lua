 
 
 
 
 

 
monsters = {
	{ config_id = 797, monster_id = 20011501, pos = { x = 2055.6, y = 222.6, z = -703.5 }, rot = { x = 0.0, y = 138.2, z = 0.0 }, level = 11, drop_id = 303143, disableWander = true, affix = { 1001 }, isElite = true }
}

 
npcs = {
}

 
gadgets = {
	{ config_id = 2078, gadget_id = 70290008, pos = { x = 2071.8, y = 202.6, z = -735.6 }, rot = { x = 0.0, y = 0.0, z = 0.0 }, level = 1 },
	{ config_id = 2079, gadget_id = 70500000, pos = { x = 2071.8, y = 202.6, z = -735.6 }, rot = { x = 0.0, y = 0.0, z = 0.0 }, level = 1, point_type = 3008, owner = 2078 }
}

 
regions = {
	{ config_id = 286, shape = RegionShape.SPHERE, radius = 8.9, pos = { x = 2075.9, y = 202.5, z = -729.9 } }
}

 
triggers = {
	{ name = "ENTER_REGION_286", event = EventType.EVENT_ENTER_REGION, source = "", condition = "condition_EVENT_ENTER_REGION_286", action = "action_EVENT_ENTER_REGION_286" }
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
		gadgets = { 2078, 2079 },
		regions = { 286 },
		triggers = { "ENTER_REGION_286" },
		rand_weight = 100
	}
}

 
 
 
 
 

 
function condition_EVENT_ENTER_REGION_286(context, evt)
	if evt.param1 ~= 286 then return false end
	
	 
	if ScriptLib.GetRegionEntityCount(context, { region_eid = evt.source_eid, entity_type = EntityType.AVATAR }) < 1 then
		return false
	end
	
	return true
end

 
function action_EVENT_ENTER_REGION_286(context, evt)
	 
	if 0 ~= ScriptLib.CreateMonster(context, { config_id = 797, delay_time = 0 }) then
	  return -1
	end
	
	 
	if 0 ~= ScriptLib.SetMonsterBattleByGroup(context, 1, 797, 133002240) then
	  return -1
	end
	
	return 0
end
