/// @DnDAction : YoYo Games.Common.If_Expression
/// @DnDVersion : 1
/// @DnDHash : 67B50B30
/// @DnDArgument : "expr" "hit"
/// @DnDArgument : "not" "1"
if(!(hit)){	/// @DnDAction : YoYo Games.Common.Variable
	/// @DnDVersion : 1
	/// @DnDHash : 7F9FD47F
	/// @DnDParent : 67B50B30
	/// @DnDArgument : "expr" "true"
	/// @DnDArgument : "var" "hit"
	hit = true;

	/// @DnDAction : YoYo Games.Common.Variable
	/// @DnDVersion : 1
	/// @DnDHash : 5B403A82
	/// @DnDParent : 67B50B30
	/// @DnDArgument : "expr" "acc * -1"
	/// @DnDArgument : "var" "acc"
	acc = acc * -1;

	/// @DnDAction : YoYo Games.Common.Variable
	/// @DnDVersion : 1
	/// @DnDHash : 3D2EDCCA
	/// @DnDParent : 67B50B30
	/// @DnDArgument : "expr" "1"
	/// @DnDArgument : "expr_relative" "1"
	/// @DnDArgument : "var" "obj_control.modeUpVal"
	obj_control.modeUpVal += 1;

	/// @DnDAction : YoYo Games.Common.Variable
	/// @DnDVersion : 1
	/// @DnDHash : 67FE6DFE
	/// @DnDParent : 67B50B30
	/// @DnDArgument : "expr" "1"
	/// @DnDArgument : "expr_relative" "1"
	/// @DnDArgument : "var" "obj_control.playerCombo"
	obj_control.playerCombo += 1;

	/// @DnDAction : YoYo Games.Common.Variable
	/// @DnDVersion : 1
	/// @DnDHash : 19633E89
	/// @DnDParent : 67B50B30
	/// @DnDArgument : "expr" "obj_control.dotScore * obj_control.modeMulVal"
	/// @DnDArgument : "expr_relative" "1"
	/// @DnDArgument : "var" "obj_control.playerScore"
	obj_control.playerScore += obj_control.dotScore * obj_control.modeMulVal;}