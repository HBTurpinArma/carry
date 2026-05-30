private _action=_this select 0;
if(isNull carryCarry)exitWith{};
if(carryCarry isKindOf"Grenade")exitWith{};
if(carryCarry isKindOf"Man")exitWith{};


private _increment=.15;
if(_action=="FORWARD")then{carryHoldDistance=carryHoldDistance+_increment};
if(_action=="BACKWARD")then{carryHoldDistance=carryHoldDistance-_increment};
if(carryHoldDistance>3)then{carryHoldDistance=3};
if(carryHoldDistance<1)then{carryHoldDistance=1};
//if(carryCarry isKindOf"Man")then{_distance=2};
private _dir=[carryCarry,player]call Carry_fnc_GetDir;
carryCarry attachTo[player,[0,carryHoldDistance,carryHeight]];
[carryCarry,_dir]call Carry_fnc_SetDir;