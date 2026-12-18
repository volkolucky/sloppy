 
 
 
 
 
 

 
InterPriorityType =
{
	OVERRIDE = 0,  
	INSERT = 1,  
	ADDITIVE = 2,  
	FREE_TO_DO = 3,  
}

 
InteractionType =
{
	NONE = 0,  
	DIALOG = 1,  
	DIALOG_NEXT = 2,  
	DIALOG_FINISH = 3,  
	DIALOG_SELECT = 4,  
	BODY_LANG = 5,  
	STEER_TO = 6,  
	LOOK_AT = 7,  
	CAMERA_MOVE = 8,  
	SOUND = 9,  
	CUTSCENE = 10,  
	SHOP_EXCHANGE = 11,  
	GADGET_TOUCH = 12,  
	EMO_SYNC = 13,  
	UI_TRIGGER = 14,  
	EMOTION = 15,  
	VISIBLE = 16,  
	LUA_ACTION = 17,  
	BLACK_SCREEN = 18,  
	GODDESS = 19,  
	SHOW_MESSAGE = 20,  
	CAMERA_FOCUS = 21,  
	DIALOG_CLEAR = 22,  
	Other = 23,  
}

 
DialogType =
{
	LOCK_FRAME = 0,  
	BUBBLE = 1,  
	NARRATION = 2,  
	Other = 3,  
}

 
DialogSteerType =
{
	FREE = 0,  
	ABSOLUTE = 1,  
	TO_LOCAL_AVATAR = 2,  
	RETURN = 3,  
	Other = 4,  
}

 
StoryCameraPosType =
{
	ABSOLUTE = 0,  
	RELATIVE_TO_INTEE = 1,  
	RELATIVE_TO_INTER = 2,  
	RELATIVE_POS_TO_INTEE = 3,  
	RELATIVE_POS_TO_INTER = 4,  
	EXIT = 5,  
	RELATIVE_TO_INTEE_ONLY = 6,  
	RELATIVE_TO_INTER_ONLY = 7,  
	Other = 8,  
}

 
StoryCameraTargetType =
{
	ABSOLUTE = 0,  
	TO_INTEE = 1,  
	TO_INTER = 2,  
	TO_MID = 3,  
	Other = 4,  
}

 
BlackScreenType =
{
	TO_KEEP_FROM_BLACK = 0,  
	TO_BLACK = 1,  
	FROM_BLACK = 2,  
	BLEND_OUT = 3,  
}

