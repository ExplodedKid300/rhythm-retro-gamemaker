/// @DnDAction : YoYo Games.Common.If_Expression
/// @DnDVersion : 1
/// @DnDHash : 55EFBB5F
/// @DnDArgument : "expr" "obj_control.currentMode = 0"
if(obj_control.currentMode = 0){	/// @DnDAction : YoYo Games.Instances.Color_Sprite
	/// @DnDVersion : 1
	/// @DnDHash : 1E1E70AF
	/// @DnDParent : 55EFBB5F
	/// @DnDArgument : "colour" "c_black"
	/// @DnDArgument : "alpha" "false"
	image_blend = c_black & $ffffff;}

/// @DnDAction : YoYo Games.Common.Else
/// @DnDVersion : 1
/// @DnDHash : 253AC63C
else{	/// @DnDAction : YoYo Games.Instances.Color_Sprite
	/// @DnDVersion : 1
	/// @DnDHash : 20BC667D
	/// @DnDParent : 253AC63C
	/// @DnDArgument : "colour" "c_white"
	/// @DnDArgument : "alpha" "false"
	image_blend = c_white & $ffffff;}

/// @DnDAction : YoYo Games.Common.Variable
/// @DnDVersion : 1
/// @DnDHash : 67BB98FA
/// @DnDArgument : "expr" "-acc"
/// @DnDArgument : "expr_relative" "1"
/// @DnDArgument : "var" "x"
x += -acc;

/// @DnDAction : YoYo Games.Common.If_Expression
/// @DnDVersion : 1
/// @DnDHash : 4D443939
/// @DnDArgument : "expr" "x > 1410"
if(x > 1410){	/// @DnDAction : YoYo Games.Instances.Destroy_Instance
	/// @DnDVersion : 1
	/// @DnDHash : 2601F99C
	/// @DnDParent : 4D443939
	instance_destroy();}

/// @DnDAction : YoYo Games.Common.If_Expression
/// @DnDVersion : 1
/// @DnDHash : 49424790
/// @DnDArgument : "expr" "x < 0"
if(x < 0){	/// @DnDAction : YoYo Games.Common.Variable
	/// @DnDVersion : 1
	/// @DnDHash : 483A4147
	/// @DnDParent : 49424790
	/// @DnDArgument : "expr" "1"
	/// @DnDArgument : "expr_relative" "1"
	/// @DnDArgument : "var" "obj_control.modeDownVal"
	obj_control.modeDownVal += 1;

	/// @DnDAction : YoYo Games.Common.Variable
	/// @DnDVersion : 1
	/// @DnDHash : 5F8B89C1
	/// @DnDParent : 49424790
	/// @DnDArgument : "var" "obj_control.playerCombo"
	obj_control.playerCombo = 0;

	/// @DnDAction : YoYo Games.Instances.Destroy_Instance
	/// @DnDVersion : 1
	/// @DnDHash : 27790AE8
	/// @DnDParent : 49424790
	instance_destroy();}