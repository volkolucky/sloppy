 
 
 
 
 

 
monsters = {
	{ config_id = 303, monster_id = 28020301, pos = { x = 2011.5, y = 215.6, z = -1000.5 }, rot = { x = 0.0, y = 0.0, z = 0.0 }, level = 0 },
	{ config_id = 304, monster_id = 28020301, pos = { x = 2017.9, y = 214.0, z = -996.5 }, rot = { x = 0.0, y = 0.0, z = 0.0 }, level = 0 },
	{ config_id = 305, monster_id = 28020301, pos = { x = 2006.5, y = 213.7, z = -983.8 }, rot = { x = 0.0, y = 0.0, z = 0.0 }, level = 0 },
	{ config_id = 306, monster_id = 28020301, pos = { x = 1990.9, y = 212.9, z = -952.6 }, rot = { x = 0.0, y = 0.0, z = 0.0 }, level = 0 },
	{ config_id = 308, monster_id = 28010201, pos = { x = 2031.6, y = 207.5, z = -971.9 }, rot = { x = 0.0, y = 0.0, z = 0.0 }, level = 0 },
	{ config_id = 309, monster_id = 28010201, pos = { x = 2029.4, y = 205.4, z = -931.7 }, rot = { x = 0.0, y = 0.0, z = 0.0 }, level = 0 },
	{ config_id = 310, monster_id = 28010201, pos = { x = 2043.7, y = 207.0, z = -985.7 }, rot = { x = 0.0, y = 0.0, z = 0.0 }, level = 0 },
	{ config_id = 311, monster_id = 28010201, pos = { x = 2029.8, y = 205.9, z = -949.5 }, rot = { x = 0.0, y = 0.0, z = 0.0 }, level = 0 }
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
		 
		 
		monsters = { 303, 308, 309 },
		gadgets = { },
		regions = { },
		triggers = { },
		rand_weight = 100
	},
	{
		 
		 
		monsters = { 304, 305, 310 },
		gadgets = { },
		regions = { },
		triggers = { },
		rand_weight = 100
	},
	{
		 
		 
		monsters = { 306, 311 },
		gadgets = { },
		regions = { },
		triggers = { },
		rand_weight = 100
	}
}

 
 
 
 
 
