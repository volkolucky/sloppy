 
 
 
 
 

 
monsters = {
	{ config_id = 751, monster_id = 28030403, pos = { x = 2012.7, y = 234.5, z = -641.0 }, rot = { x = 0.0, y = 0.0, z = 0.0 }, level = 0, pose_id = 2 },
	{ config_id = 752, monster_id = 28030403, pos = { x = 2009.4, y = 233.8, z = -641.9 }, rot = { x = 0.0, y = 0.0, z = 0.0 }, level = 0, pose_id = 2 },
	{ config_id = 753, monster_id = 28030403, pos = { x = 2011.4, y = 234.4, z = -638.9 }, rot = { x = 0.0, y = 0.0, z = 0.0 }, level = 0, pose_id = 2 },
	{ config_id = 754, monster_id = 28030403, pos = { x = 2008.8, y = 233.9, z = -639.2 }, rot = { x = 0.0, y = 0.0, z = 0.0 }, level = 0, pose_id = 2 }
}

 
npcs = {
}

 
gadgets = {
	{ config_id = 2082, gadget_id = 70210023, pos = { x = 1948.4, y = 262.8, z = -310.9 }, rot = { x = 0.0, y = 114.5, z = 0.0 }, level = 1, chest_drop_id = 403322, state = GadgetState.ChestBramble, isOneoff = true, persistent = true, type = GadgetType.GADGET_WORLD_CHECT }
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
		 
		 
		monsters = { 751, 752, 753, 754 },
		gadgets = { },
		regions = { },
		triggers = { },
		rand_weight = 100
	}
}

 
 
 
 
 
