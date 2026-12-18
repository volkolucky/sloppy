 
 
 
 
 

 
monsters = {
	{ config_id = 1475, monster_id = 20010401, pos = { x = 2445.7, y = 290.2, z = -1570.1 }, rot = { x = 0.0, y = 283.5, z = 0.0 }, level = 12, drop_id = 303143, isElite = true }
}

 
npcs = {
}

 
gadgets = {
	{ config_id = 4182, gadget_id = 70210031, pos = { x = 2447.0, y = 290.5, z = -1570.7 }, rot = { x = 8.8, y = 283.5, z = 356.0 }, level = 1, chest_drop_id = 403243, showcutscene = true, isOneoff = true, persistent = true, type = GadgetType.GADGET_WORLD_CHECT }
}

 
regions = {
	{ config_id = 528, shape = RegionShape.SPHERE, radius = 8.6, pos = { x = 2444.8, y = 290.1, z = -1570.5 } },
	{ config_id = 532, shape = RegionShape.SPHERE, radius = 5, pos = { x = 2445.2, y = 290.3, z = -1571.4 } }
}

 
triggers = {
	{ name = "ENTER_REGION_528", event = EventType.EVENT_ENTER_REGION, source = "", condition = "condition_EVENT_ENTER_REGION_528", action = "action_EVENT_ENTER_REGION_528" },
	{ name = "ANY_MONSTER_DIE_532", event = EventType.EVENT_ANY_MONSTER_DIE, source = "", condition = "condition_EVENT_ANY_MONSTER_DIE_532", action = "action_EVENT_ANY_MONSTER_DIE_532" }
}

 
variables = {
}

 
 
 
 
 

 
init_config = {
	suite = 1,
	rand_suite = false,
	npcs = { }
}

 
 
 
 
 

suites = {
	{
		 
		 
		monsters = { },
		gadgets = { },
		regions = { 528, 532 },
		triggers = { "ENTER_REGION_528", "ANY_MONSTER_DIE_532" },
		rand_weight = 100
	},
	{
		 
		 
		monsters = { },
		gadgets = { 4182 },
		regions = { },
		triggers = { },
		rand_weight = 100
	}
}

 
 
 
 
 

 
function condition_EVENT_ENTER_REGION_528(context, evt)
	if evt.param1 ~= 528 then return false end
	
	 
	if ScriptLib.GetRegionEntityCount(context, { region_eid = evt.source_eid, entity_type = EntityType.AVATAR }) < 1 then
		return false
	end
	
	return true
end

 
function action_EVENT_ENTER_REGION_528(context, evt)
	 
	if 0 ~= ScriptLib.CreateMonster(context, { config_id = 1475, delay_time = 0 }) then
	  return -1
	end
	
	return 0
end

 
function condition_EVENT_ANY_MONSTER_DIE_532(context, evt)
	 
	if ScriptLib.GetGroupMonsterCount(context) ~= 0 then
		return false
	end
	
	return true
end

 
function action_EVENT_ANY_MONSTER_DIE_532(context, evt)
		 
		if 0 ~= ScriptLib.RefreshGroup(context, { group_id = 133003443, suite = 2 }) then
			return -1
		end
	
	return 0
end
