 
 
 
 
 

 
monsters = {
}

 
npcs = {
}

 
gadgets = {
	{ config_id = 378, gadget_id = 70210041, pos = { x = 2808.5, y = 207.5, z = 373.0 }, rot = { x = 0.0, y = 125.2, z = 0.0 }, level = 1, chest_drop_id = 403245, showcutscene = true, isOneoff = true, persistent = true },
	{ config_id = 536, gadget_id = 70690006, pos = { x = 2803.4, y = 208.2, z = 375.6 }, rot = { x = 0.0, y = 43.3, z = 0.0 }, level = 1 }
}

 
regions = {
}

 
triggers = {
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
		gadgets = { 378, 536 },
		regions = { },
		triggers = { },
		rand_weight = 100
	}
}

 
 
 
 
 
