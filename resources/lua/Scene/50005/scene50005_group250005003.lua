 
 
 
 
 

 
monsters = {
	{ config_id = 10, monster_id = 20011201, pos = { x = 132.5, y = 4.0, z = -63.9 }, rot = { x = 0.0, y = 265.5, z = 0.0 }, level = 20, disableWander = true },
	{ config_id = 11, monster_id = 20011201, pos = { x = 133.4, y = 4.0, z = -66.1 }, rot = { x = 0.0, y = 270.6, z = 0.0 }, level = 20, disableWander = true },
	{ config_id = 12, monster_id = 20011201, pos = { x = 134.8, y = 4.0, z = -62.8 }, rot = { x = 0.0, y = 269.7, z = 0.0 }, level = 20, disableWander = true },
	{ config_id = 13, monster_id = 22010101, pos = { x = 136.3, y = 4.0, z = -64.6 }, rot = { x = 0.0, y = 261.1, z = 0.0 }, level = 20, disableWander = true }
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
		 
		 
		monsters = { 10, 11, 12, 13 },
		gadgets = { },
		regions = { },
		triggers = { },
		rand_weight = 100
	}
}

 
 
 
 
 
