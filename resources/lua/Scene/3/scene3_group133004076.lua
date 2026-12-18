 
 
 
 
 

 
monsters = {
	{ config_id = 218, monster_id = 28010102, pos = { x = 2228.6, y = 202.6, z = -523.3 }, rot = { x = 0.0, y = 0.0, z = 0.0 }, level = 0 },
	{ config_id = 219, monster_id = 28010102, pos = { x = 2243.3, y = 203.0, z = -506.1 }, rot = { x = 0.0, y = 0.0, z = 0.0 }, level = 0 }
}

 
npcs = {
}

 
gadgets = {
	{ config_id = 276, gadget_id = 70500000, pos = { x = 2235.9, y = 202.4, z = -523.9 }, rot = { x = 0.0, y = 106.4, z = 0.0 }, level = 1, point_type = 2005 },
	{ config_id = 285, gadget_id = 70290008, pos = { x = 2202.6, y = 202.4, z = -525.6 }, rot = { x = 0.0, y = 0.0, z = 0.0 }, level = 1 },
	{ config_id = 286, gadget_id = 70500000, pos = { x = 2202.6, y = 202.4, z = -525.6 }, rot = { x = 0.0, y = 0.0, z = 0.0 }, level = 1, point_type = 3008, owner = 285 }
}

 
regions = {
}

 
triggers = {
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
		 
		 
		monsters = { 218, 219 },
		gadgets = { 276, 285, 286 },
		regions = { },
		triggers = { },
		rand_weight = 100
	}
}

 
 
 
 
 
