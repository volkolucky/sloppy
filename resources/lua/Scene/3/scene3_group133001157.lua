 
 
 
 
 

 
monsters = {
}

 
npcs = {
}

 
gadgets = {
}

 
regions = {
	{ config_id = 181, shape = RegionShape.SPHERE, radius = 13.2, pos = { x = 1253.1, y = 254.6, z = -1480.8 } }
}

 
triggers = {
	{ name = "ENTER_REGION_181", event = EventType.EVENT_ENTER_REGION, source = "", condition = "condition_EVENT_ENTER_REGION_181", action = "action_EVENT_ENTER_REGION_181" }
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
		regions = { 181 },
		triggers = { "ENTER_REGION_181" },
		rand_weight = 100
	}
}

 
 
 
 
 

 
function condition_EVENT_ENTER_REGION_181(context, evt)
	if evt.param1 ~= 181 then return false end
	
	 
	if ScriptLib.GetRegionEntityCount(context, { region_eid = evt.source_eid, entity_type = EntityType.AVATAR }) < 1 then
		return false
	end
	
	return true
end

 
function action_EVENT_ENTER_REGION_181(context, evt)
	 
	if 0 ~= ScriptLib.SetMonsterBattleByGroup(context, 1, 415, 133001089) then
	  return -1
	end
	
	 
	if 0 ~= ScriptLib.SetMonsterBattleByGroup(context, 1, 416, 133001089) then
	  return -1
	end
	
	 
	if 0 ~= ScriptLib.SetMonsterBattleByGroup(context, 1, 417, 133001089) then
	  return -1
	end
	
	 
	if 0 ~= ScriptLib.SetMonsterBattleByGroup(context, 1, 418, 133001089) then
	  return -1
	end
	
	return 0
end
