/// @DnDAction : YoYo Games.Common.Variable
/// @DnDVersion : 1
/// @DnDHash : 5AEE23B0
/// @DnDArgument : "expr" "1"
/// @DnDArgument : "expr_relative" "1"
/// @DnDArgument : "var" "c"
c += 1;

/// @DnDAction : YoYo Games.Common.If_Expression
/// @DnDVersion : 1
/// @DnDHash : 55EFBB5F
/// @DnDArgument : "expr" "obj_control.currentMode == 0"
if(obj_control.currentMode == 0){	/// @DnDAction : YoYo Games.Instances.Color_Sprite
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
/// @DnDArgument : "expr" "x < 30 && !miss"
if(x < 30 && !miss){	/// @DnDAction : YoYo Games.Common.Variable
	/// @DnDVersion : 1
	/// @DnDHash : 6FCE488E
	/// @DnDParent : 49424790
	/// @DnDArgument : "expr" "true"
	/// @DnDArgument : "var" "miss"
	miss = true;

	/// @DnDAction : YoYo Games.Common.If_Expression
	/// @DnDVersion : 1
	/// @DnDHash : 7F473773
	/// @DnDParent : 49424790
	/// @DnDArgument : "expr" "global.modeDownVals[obj_control.currentMode] - obj_control.modeDownVal <= 5"
	if(global.modeDownVals[obj_control.currentMode] - obj_control.modeDownVal <= 5){	/// @DnDAction : YoYo Games.Instances.Create_Instance
		/// @DnDVersion : 1
		/// @DnDHash : 3A39FF83
		/// @DnDParent : 7F473773
		/// @DnDArgument : "xpos" "50"
		/// @DnDArgument : "ypos" "y"
		/// @DnDArgument : "var" "t"
		/// @DnDArgument : "var_temp" "1"
		/// @DnDArgument : "objectid" "Object8_1"
		/// @DnDSaveInfo : "objectid" "Object8_1"
		var t = instance_create_layer(50, y, "Instances", Object8_1);}

	/// @DnDAction : YoYo Games.Audio.Play_Audio
	/// @DnDVersion : 1.1
	/// @DnDHash : 7C2896C7
	/// @DnDParent : 49424790
	/// @DnDArgument : "soundid" "missSound"
	/// @DnDSaveInfo : "soundid" "missSound"
	audio_play_sound(missSound, 0, 0, 1.0, undefined, 1.0);

	/// @DnDAction : YoYo Games.Common.Variable
	/// @DnDVersion : 1
	/// @DnDHash : 5460D81A
	/// @DnDParent : 49424790
	/// @DnDArgument : "expr" "1"
	/// @DnDArgument : "expr_relative" "1"
	/// @DnDArgument : "var" "obj_paddle.dotIndex"
	obj_paddle.dotIndex += 1;

	/// @DnDAction : YoYo Games.Common.Variable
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

	/// @DnDAction : YoYo Games.Common.If_Expression
	/// @DnDVersion : 1
	/// @DnDHash : 6BAA09EA
	/// @DnDParent : 49424790
	/// @DnDArgument : "expr" "x < 0"
	if(x < 0){	/// @DnDAction : YoYo Games.Instances.Destroy_Instance
		/// @DnDVersion : 1
		/// @DnDHash : 27790AE8
		/// @DnDParent : 6BAA09EA
		instance_destroy();}}