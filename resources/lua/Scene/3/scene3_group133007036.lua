 
 
 
 
 

 
monsters = {
	{ config_id = 72, monster_id = 21030301, pos = { x = 2768.8, y = 230.7, z = 447.1 }, rot = { x = 0.0, y = 63.1, z = 0.0 }, level = 20, drop_id = 303005, disableWander = true },
	{ config_id = 73, monster_id = 21030301, pos = { x = 2770.6, y = 230.7, z = 449.9 }, rot = { x = 0.0, y = 165.3, z = 0.0 }, level = 20, drop_id = 303005, disableWander = true },
	{ config_id = 74, monster_id = 21030301, pos = { x = 2772.6, y = 230.7, z = 446.8 }, rot = { x = 0.0, y = 288.2, z = 0.0 }, level = 20, drop_id = 303005, disableWander = true }
}

 
npcs = {
}

 
gadgets = {
	{ config_id = 649, gadget_id = 70310006, pos = { x = 2770.7, y = 230.7, z = 447.8 }, rot = { x = 0.0, y = 161.9, z = 0.0 }, level = 1 }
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
		 
		 
		monsters = { 72, 73, 74 },
		gadgets = { 649 },
		regions = { },
		triggers = { },
		rand_weight = 100
	}
}

 
 
 
 
 
