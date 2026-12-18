 
 
 
 
 
 

 
ActorType =
{
	INVALID = 0,  
	BASE_ENTITY = 1,  
	NPC_ACTOR = 2,  
	QUEST_ACTOR = 3,  
	GLOBAL_ACTOR = 4,  
	GADGET_ACTOR = 5,  
	SUB_GLOBAL_ACTOR = 6,  
	CUTSCENE_ACTOR = 7,  
	INTERACTION_ACTOR = 8,  
}

 
TaskID =
{
	MOVE_TASK_ID = 0,  
	NARRATOR_TASK_ID = 1,  
	LOCK_TASK_ID = 2,  
	THREAD_TASK_ID = 3,  
	TRANSMIT_BTN_ID = 4,  
	WARNING_TASK_ID = 5,  
}

 
InterTimingType =
{
	ENTER = 0,  
	BTN = 1,  
	EXIT = 2,  
}

 
ActorEvtTargetType =
{
	SINGLE = 0,  
	ALL = 1,  
}

 
WeatherType =
{
	ClearSky = 0,  
	Cloudy = 1,  
	Foggy = 2,  
	Rain = 3,  
	Snow = 4,  
	Storm = 5,  
}

 
LuaTaskType =
{
	NORMAL = 0,  
	MOVE = 1,  
	THREAT = 2,  
	FREE_STYLE = 3,  
	LIMIT_REGION = 4,  
	BTN_TRANS = 5,  
	STEER = 6,  
}

 
BeFollowState =
{
	ING = 0,  
	WAITING = 1,  
	TRANS = 2,  
	PRE_FAILED = 3,  
	FAILED = 4,  
	SUCCESS = 5,  
}

 
NarratorState =
{
	ING = 0,  
	PAUSING = 1,  
}

 
QState =
{
	INVALID = -1,  
	ACCEPTED = 0,  
	UPDATED = 1,  
	FINISHED = 2,  
	FAILED = 3,  
}

 
DistType =
{
	EULER = 0,  
	EULER_XZ = 1,  
}

