 
 
 
 
 

 
monsters = {
}

 
npcs = {
}

 
gadgets = {
	{ config_id = 701, gadget_id = 70690006, pos = { x = 2477.2, y = 245.7, z = 452.9 }, rot = { x = 0.0, y = 123.5, z = 0.0 }, level = 1 },
	{ config_id = 702, gadget_id = 70690006, pos = { x = 2476.1, y = 263.7, z = 438.8 }, rot = { x = 0.0, y = 150.0, z = 0.0 }, level = 1 }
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
		gadgets = { 701, 702 },
		regions = { },
		triggers = { },
		rand_weight = 100
	}
}

 
 
 
 
 
