/// @DnDAction : YoYo Games.Instances.Color_Sprite
/// @DnDVersion : 1
/// @DnDHash : 7E2A140D
/// @DnDArgument : "colour" "global.modeCol1[obj_control.currentMode]"
/// @DnDArgument : "alpha" "false"
image_blend = global.modeCol1[obj_control.currentMode] & $ffffff;

/// @DnDAction : YoYo Games.Common.Variable
/// @DnDVersion : 1
/// @DnDHash : 68137869
/// @DnDArgument : "expr" "40"
/// @DnDArgument : "var" "x"
x = 40;

/// @DnDAction : YoYo Games.Common.If_Expression
/// @DnDVersion : 1
/// @DnDHash : 64E156EB
/// @DnDArgument : "expr" "test == 1"
if(test == 1){	/// @DnDAction : YoYo Games.Common.Variable
	/// @DnDVersion : 1
	/// @DnDHash : 44451305
	/// @DnDParent : 64E156EB
	/// @DnDArgument : "expr" "clamp(posVal, 110, 670)"
	/// @DnDArgument : "var" "y"
	y = clamp(posVal, 110, 670);}

/// @DnDAction : YoYo Games.Common.Else
/// @DnDVersion : 1
/// @DnDHash : 57553A36
else{	/// @DnDAction : YoYo Games.Common.If_Expression
	/// @DnDVersion : 1
	/// @DnDHash : 293DCBBB
	/// @DnDParent : 57553A36
	/// @DnDArgument : "expr" "test == 2"
	if(test == 2){	/// @DnDAction : YoYo Games.Common.Variable
		/// @DnDVersion : 1
		/// @DnDHash : 74FB7792
		/// @DnDParent : 293DCBBB
		/// @DnDArgument : "expr" "385"
		/// @DnDArgument : "var" "y"
		y = 385;}

	/// @DnDAction : YoYo Games.Common.Else
	/// @DnDVersion : 1
	/// @DnDHash : 4837119C
	/// @DnDParent : 57553A36
	else{	/// @DnDAction : YoYo Games.Common.Variable
		/// @DnDVersion : 1
		/// @DnDHash : 250B9E1B
		/// @DnDParent : 4837119C
		/// @DnDArgument : "expr" "clamp(mouse_y, 110, 670)"
		/// @DnDArgument : "var" "y"
		y = clamp(mouse_y, 110, 670);}}