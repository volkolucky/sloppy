 
 
 
 
 

 
monsters = {
	{ config_id = 1067, monster_id = 28020102, pos = { x = 2725.3, y = 252.3, z = -1267.9 }, rot = { x = 0.0, y = 0.0, z = 0.0 }, level = 0 }
}

 
npcs = {
}

 
gadgets = {
	{ config_id = 3418, gadget_id = 70500000, pos = { x = 2693.2, y = 244.9, z = -1213.3 }, rot = { x = 0.0, y = 4.9, z = 0.0 }, level = 1, point_type = 1001 },
	{ config_id = 3419, gadget_id = 70500000, pos = { x = 2677.8, y = 240.9, z = -1221.0 }, rot = { x = 8.9, y = 299.5, z = 0.0 }, level = 1, point_type = 2008 }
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
		 
		 
		monsters = { 1067 },
		gadgets = { 3418, 3419 },
		regions = { },
		triggers = { },
		rand_weight = 100
	}
}

 
 
 
 
 
