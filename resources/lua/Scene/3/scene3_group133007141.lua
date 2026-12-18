 
 
 
 
 

 
monsters = {
}

 
npcs = {
}

 
gadgets = {
	{ config_id = 479, gadget_id = 70210021, pos = { x = 2754.4, y = 211.2, z = 346.8 }, rot = { x = 0.0, y = 51.0, z = 0.0 }, level = 1, chest_drop_id = 403325, isOneoff = true, persistent = true },
	{ config_id = 480, gadget_id = 70220021, pos = { x = 2753.1, y = 210.1, z = 348.2 }, rot = { x = 8.8, y = 206.0, z = 10.5 }, level = 1 }
}

 
regions = {
	{ config_id = 255, shape = RegionShape.SPHERE, radius = 5, pos = { x = 2755.7, y = 212.0, z = 346.6 } }
}

 
triggers = {
	{ name = "ANY_GADGET_DIE_255", event = EventType.EVENT_ANY_GADGET_DIE, source = "", condition = "condition_EVENT_ANY_GADGET_DIE_255", action = "action_EVENT_ANY_GADGET_DIE_255", tlog_tag = "风龙_141_碎石堆宝箱_成功" }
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
		gadgets = { 480 },
		regions = { 255 },
		triggers = { "ANY_GADGET_DIE_255" },
		rand_weight = 100
	}
}

 
 
 
 
 

 
function condition_EVENT_ANY_GADGET_DIE_255(context, evt)
	if 480 ~= evt.param1 then
		return false
	end
	
	return true
end

 
function action_EVENT_ANY_GADGET_DIE_255(context, evt)
	 
	if 0 ~= ScriptLib.CreateGadget(context, { config_id = 479 }) then
	  return -1
	end
	
	return 0
end
