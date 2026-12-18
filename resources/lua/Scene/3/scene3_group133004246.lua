 
 
 
 
 

 
monsters = {
	{ config_id = 633, monster_id = 20011401, pos = { x = 2520.9, y = 253.2, z = -320.6 }, rot = { x = 0.0, y = 143.4, z = 0.0 }, level = 12, drop_id = 303043 },
	{ config_id = 634, monster_id = 20011401, pos = { x = 2520.2, y = 253.1, z = -322.6 }, rot = { x = 0.0, y = 124.1, z = 0.0 }, level = 12, drop_id = 303043 },
	{ config_id = 635, monster_id = 20011401, pos = { x = 2523.4, y = 252.9, z = -320.1 }, rot = { x = 0.0, y = 216.7, z = 0.0 }, level = 12, drop_id = 303043 },
	{ config_id = 636, monster_id = 20011401, pos = { x = 2523.4, y = 252.9, z = -322.7 }, rot = { x = 0.0, y = 204.5, z = 0.0 }, level = 12, drop_id = 303043 }
}

 
npcs = {
}

 
gadgets = {
}

 
regions = {
	{ config_id = 273, shape = RegionShape.SPHERE, radius = 3, pos = { x = 2521.8, y = 253.2, z = -321.4 } }
}

 
triggers = {
	{ name = "ENTER_REGION_273", event = EventType.EVENT_ENTER_REGION, source = "", condition = "", action = "" }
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
		 
		 
		monsters = { 633, 634, 635, 636 },
		gadgets = { },
		regions = { 273 },
		triggers = { "ENTER_REGION_273" },
		rand_weight = 100
	}
}

 
 
 
 
 

 

 
