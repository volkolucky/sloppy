 
 
 
 
 

 
monsters = {
	{ config_id = 101, monster_id = 20011101, pos = { x = 2610.7, y = 230.9, z = 102.3 }, rot = { x = 0.0, y = 0.0, z = 0.0 }, level = 20, drop_id = 303005 },
	{ config_id = 102, monster_id = 20010901, pos = { x = 2619.4, y = 229.7, z = 88.6 }, rot = { x = 0.0, y = 0.0, z = 0.0 }, level = 20, drop_id = 303005 }
}

 
npcs = {
}

 
gadgets = {
	{ config_id = 923, gadget_id = 70210041, pos = { x = 2652.4, y = 325.1, z = 132.1 }, rot = { x = 0.0, y = 166.1, z = 0.0 }, level = 1, chest_drop_id = 403245, isOneoff = true, persistent = true, type = GadgetType.GADGET_WORLD_CHECT },
	{ config_id = 924, gadget_id = 70210021, pos = { x = 2699.9, y = 226.6, z = 84.9 }, rot = { x = 0.0, y = 38.0, z = 0.0 }, level = 1, chest_drop_id = 403325, isOneoff = true, persistent = true, type = GadgetType.GADGET_WORLD_CHECT }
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
		 
		 
		monsters = { 101, 102 },
		gadgets = { 923 },
		regions = { },
		triggers = { },
		rand_weight = 100
	}
}

 
 
 
 
 
