 
 
 
 
 

 
monsters = {
}

 
npcs = {
}

 
gadgets = {
	{ config_id = 2883, gadget_id = 70210051, pos = { x = 1210.7, y = 274.1, z = -1696.4 }, rot = { x = 0.0, y = 76.2, z = 0.0 }, level = 1, chest_drop_id = 403021, isOneoff = true, persistent = true },
	{ config_id = 2884, gadget_id = 70210006, pos = { x = 1210.7, y = 274.1, z = -1696.4 }, rot = { x = 0.0, y = 78.4, z = 0.0 }, level = 1, chest_drop_id = 403143 }
}

 
regions = {
}

 
triggers = {
}

 
variables = {
}

 
 
 
 
 

 
init_config = {
	suite = 1,
	rand_suite = false,
	npcs = { }
}

 
 
 
 
 

suites = {
	{
		 
		 
		monsters = { },
		gadgets = { 2884 },
		regions = { },
		triggers = { },
		rand_weight = 100
	},
	{
		 
		 
		monsters = { },
		gadgets = { 2883 },
		regions = { },
		triggers = { },
		rand_weight = 0
	}
}

 
 
 
 
 
