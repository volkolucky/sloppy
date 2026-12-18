 
 
 
 
 
 

 
AbilityTargetting =
{
	Self = 0,  
	Caster = 1,  
	Target = 2,  
	SelfAttackTarget = 3,  
	Other = 4,  
	Owner = 5,  
	CurTeamAvatars = 6,  
	CurLocalAvatar = 7,  
}

 
MixinPredicate =
{
	Greater = 0,  
	GreaterOrEqual = 1,  
	Equal = 2,  
	Lesser = 3,  
	LesserOrEqual = 4,  
}

 
MixinTargetting =
{
	None = 0,  
	Allied = 1,  
	Enemy = 2,  
	All = 3,  
}

 
AbilityState =
{
	None = 0,
	Invincible = 1 << 0,  
	DenyLockOn = 1 << 1,  
	IsGhostToAllied = 1 << 2,  
	IsGhostToEnemy = 1 << 3,  
	ElementBurning = 1 << 4,  
	ElementWet = 1 << 5,  
	ElementGrassGrowing = 1 << 6,  
	Frozen = 1 << 7,  
	Paralyze = 1 << 8,  
}

 
PropertyType =
{
	Entity = 0,
	Actor = 1,
}

 
StackMethod =
{
	Top = 0,  
	Sum = 1,  
	Multiplied = 2,  
	OneMinusMultiplied = 3,  
}

