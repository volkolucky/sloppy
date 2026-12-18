 
 
 
 
 

 
monsters = {
}

 
npcs = {
}

 
gadgets = {
	{ config_id = 687, gadget_id = 70680001, pos = { x = 2648.7, y = 213.1, z = -186.5 }, rot = { x = 0.0, y = 0.0, z = 0.0 }, level = 1, arguments = { 5, 10, 5 } },
	{ config_id = 688, gadget_id = 70680002, pos = { x = 2647.9, y = 235.0, z = -189.4 }, rot = { x = 0.0, y = 0.0, z = 0.0 }, level = 1 },
	{ config_id = 690, gadget_id = 70680004, pos = { x = 2643.1, y = 257.0, z = -189.3 }, rot = { x = 0.0, y = 0.0, z = 0.0 }, level = 1 },
	{ config_id = 691, gadget_id = 70690001, pos = { x = 2643.1, y = 277.0, z = -189.3 }, rot = { x = 270.0, y = 0.0, z = 0.0 }, level = 1 },
	{ config_id = 692, gadget_id = 70690001, pos = { x = 2643.1, y = 287.0, z = -189.3 }, rot = { x = 270.0, y = 0.0, z = 0.0 }, level = 1 }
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
		gadgets = { 687, 688, 690, 691, 692 },
		regions = { },
		triggers = { },
		rand_weight = 100
	}
}

 
 
 
 
 
