/// @DnDAction : YoYo Games.Common.If_Expression
/// @DnDVersion : 1
/// @DnDHash : 67B50B30
/// @DnDArgument : "expr" "hit"
/// @DnDArgument : "not" "1"
if(!(hit)){	/// @DnDAction : YoYo Games.Common.If_Expression
	/// @DnDVersion : 1
	/// @DnDHash : 1D87857A
	/// @DnDParent : 67B50B30
	/// @DnDArgument : "expr" "obj_control.overflowMul >= 1"
	if(obj_control.overflowMul >= 1){	/// @DnDAction : YoYo Games.Audio.Play_Audio
		/// @DnDVersion : 1.1
		/// @DnDHash : 26E786E3
		/// @DnDParent : 1D87857A
		/// @DnDArgument : "soundid" "_8"
		/// @DnDSaveInfo : "soundid" "_8"
		audio_play_sound(_8, 0, 0, 1.0, undefined, 1.0);}

	/// @DnDAction : YoYo Games.Common.Else
	/// @DnDVersion : 1
	/// @DnDHash : 3283B88C
	/// @DnDParent : 67B50B30
	else{	/// @DnDAction : YoYo Games.Audio.Play_Audio
		/// @DnDVersion : 1.1
		/// @DnDHash : 30E3BB82
		/// @DnDParent : 3283B88C
		/// @DnDArgument : "soundid" "global.modeSFX[obj_control.currentMode]"
		audio_play_sound(global.modeSFX[obj_control.currentMode], 0, 0, 1.0, undefined, 1.0);}

	/// @DnDAction : YoYo Games.Common.Variable
	/// @DnDVersion : 1
	/// @DnDHash : 74D4E06C
	/// @DnDParent : 67B50B30
	/// @DnDArgument : "expr" "1"
	/// @DnDArgument : "expr_relative" "1"
	/// @DnDArgument : "var" "obj_paddle.dotIndex"
	obj_paddle.dotIndex += 1;

	/// @DnDAction : YoYo Games.Common.Variable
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
	obj_control.playerScore += obj_control.dotScore * obj_control.modeMulVal;

	/// @DnDAction : YoYo Games.Common.If_Expression
	/// @DnDVersion : 1
	/// @DnDHash : 7A7C8928
	/// @DnDParent : 67B50B30
	/// @DnDArgument : "expr" "obj_control.playerCombo >= 10"
	if(obj_control.playerCombo >= 10){	/// @DnDAction : YoYo Games.Instances.Create_Instance
		/// @DnDVersion : 1
		/// @DnDHash : 335EC236
		/// @DnDParent : 7A7C8928
		/// @DnDArgument : "xpos" "50"
		/// @DnDArgument : "ypos" "y"
		/// @DnDArgument : "var" "t"
		/// @DnDArgument : "var_temp" "1"
		/// @DnDArgument : "objectid" "Object8"
		/// @DnDSaveInfo : "objectid" "Object8"
		var t = instance_create_layer(50, y, "Instances", Object8);}}