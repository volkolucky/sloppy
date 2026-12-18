 
 
 
 
 

 
monsters = {
}

 
npcs = {
}

 
gadgets = {
	{ config_id = 660, gadget_id = 70690001, pos = { x = 2543.3, y = 218.6, z = -40.9 }, rot = { x = 350.0, y = 24.1, z = 0.0 }, level = 1 },
	{ config_id = 694, gadget_id = 70690001, pos = { x = 2548.0, y = 221.1, z = -29.8 }, rot = { x = 350.0, y = 24.1, z = 0.0 }, level = 1 },
	{ config_id = 695, gadget_id = 70690001, pos = { x = 2552.4, y = 223.5, z = -18.4 }, rot = { x = 350.0, y = 24.1, z = 0.0 }, level = 1 },
	{ config_id = 696, gadget_id = 70690001, pos = { x = 2557.1, y = 226.0, z = -5.5 }, rot = { x = 350.0, y = 24.1, z = 0.0 }, level = 1 }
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
		gadgets = { 660, 694, 695, 696 },
		regions = { },
		triggers = { },
		rand_weight = 100
	}
}

 
 
 
 
 
