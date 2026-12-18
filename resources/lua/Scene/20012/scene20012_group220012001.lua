 
 
 
 
 

 
monsters = {
	{ config_id = 1, monster_id = 21010201, pos = { x = -4.0, y = 52.0, z = 18.8 }, rot = { x = 0.0, y = 89.7, z = 0.0 }, level = 0 },
	{ config_id = 2, monster_id = 21010201, pos = { x = 4.6, y = 52.0, z = 17.3 }, rot = { x = 0.0, y = 270.6, z = 0.0 }, level = 0 }
}

 
npcs = {
}

 
gadgets = {
	{ config_id = 1, gadget_id = 70220003, pos = { x = 18.9, y = 51.0, z = 46.4 }, rot = { x = 0.0, y = 181.6, z = 0.0 }, level = 1 },
	{ config_id = 2, gadget_id = 70220003, pos = { x = -8.3, y = 47.0, z = 71.4 }, rot = { x = 0.0, y = 180.0, z = 0.0 }, level = 1 },
	{ config_id = 3, gadget_id = 70220003, pos = { x = -3.2, y = 47.0, z = 71.4 }, rot = { x = 0.0, y = 180.0, z = 0.0 }, level = 1 }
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
		 
		 
		monsters = { 1, 2 },
		gadgets = { 1, 2, 3 },
		regions = { },
		triggers = { },
		rand_weight = 100
	}
}

 
 
 
 
 
