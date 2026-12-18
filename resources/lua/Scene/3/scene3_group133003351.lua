 
 
 
 
 

 
monsters = {
}

 
npcs = {
}

 
gadgets = {
	{ config_id = 3481, gadget_id = 70900009, pos = { x = 2328.0, y = 308.6, z = -1756.5 }, rot = { x = 0.0, y = 245.9, z = 0.0 }, level = 1, persistent = true }
}

 
regions = {
	{ config_id = 415, shape = RegionShape.SPHERE, radius = 5, pos = { x = 2336.4, y = 285.7, z = -1754.3 } }
}

 
triggers = {
	{ name = "GADGET_STATE_CHANGE_415", event = EventType.EVENT_GADGET_STATE_CHANGE, source = "", condition = "", action = "action_EVENT_GADGET_STATE_CHANGE_415" }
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
		regions = { },
		triggers = { },
		rand_weight = 100
	},
	{
		 
		 
		monsters = { },
		gadgets = { 3481 },
		regions = { 415 },
		triggers = { "GADGET_STATE_CHANGE_415" },
		rand_weight = 100
	}
}

 
 
 
 
 

 

 
function action_EVENT_GADGET_STATE_CHANGE_415(context, evt)
		 
		if 0 ~= ScriptLib.RefreshGroup(context, { group_id = 133003352, suite = 2 }) then
			return -1
		end
	
	return 0
end
