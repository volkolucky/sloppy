 
 
 
 
 

 
monsters = {
	{ config_id = 376, monster_id = 28050101, pos = { x = 1870.8, y = 253.5, z = -566.5 }, rot = { x = 0.0, y = 0.0, z = 0.0 }, level = 9 },
	{ config_id = 382, monster_id = 28050101, pos = { x = 1860.6, y = 258.5, z = -573.5 }, rot = { x = 0.0, y = 0.0, z = 0.0 }, level = 9 },
	{ config_id = 385, monster_id = 28050101, pos = { x = 1885.4, y = 254.2, z = -524.5 }, rot = { x = 0.0, y = 0.0, z = 0.0 }, level = 9 },
	{ config_id = 386, monster_id = 28050101, pos = { x = 1869.5, y = 247.1, z = -521.0 }, rot = { x = 0.0, y = 0.0, z = 0.0 }, level = 9 },
	{ config_id = 392, monster_id = 28050101, pos = { x = 1856.9, y = 258.1, z = -574.3 }, rot = { x = 0.0, y = 0.0, z = 0.0 }, level = 9 }
}

 
npcs = {
}

 
gadgets = {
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
		 
		 
		monsters = { 376 },
		gadgets = { },
		regions = { },
		triggers = { },
		rand_weight = 100
	},
	{
		 
		 
		monsters = { 382 },
		gadgets = { },
		regions = { },
		triggers = { },
		rand_weight = 100
	},
	{
		 
		 
		monsters = { 385, 386, 392 },
		gadgets = { },
		regions = { },
		triggers = { },
		rand_weight = 100
	}
}

 
 
 
 
 
