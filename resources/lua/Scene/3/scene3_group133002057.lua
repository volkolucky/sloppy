 
 
 
 
 

 
monsters = {
}

 
npcs = {
}

 
gadgets = {
}

 
regions = {
	{ config_id = 43, shape = RegionShape.SPHERE, radius = 5, pos = { x = 1597.2, y = 262.9, z = -549.3 } }
}

 
triggers = {
	{ name = "GATHER_43", event = EventType.EVENT_GATHER, source = "954", condition = "", action = "action_EVENT_GATHER_43" }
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
		regions = { 43 },
		triggers = { "GATHER_43" },
		rand_weight = 100
	}
}

 
 
 
 
 

 

 
function action_EVENT_GATHER_43(context, evt)
	 
	if 0 ~= ScriptLib.CreateGadget(context, { config_id = 955 }) then
		return -1
	end
	
	return 0
end
