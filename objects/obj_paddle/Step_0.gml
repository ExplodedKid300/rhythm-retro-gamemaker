/// @DnDAction : YoYo Games.Instances.Color_Sprite
/// @DnDVersion : 1
/// @DnDHash : 7E2A140D
/// @DnDArgument : "colour" "global.modeCol1[obj_control.currentMode]"
/// @DnDArgument : "alpha" "false"
image_blend = global.modeCol1[obj_control.currentMode] & $ffffff;

/// @DnDAction : YoYo Games.Common.Variable
/// @DnDVersion : 1
/// @DnDHash : 250B9E1B
/// @DnDInput : 2
/// @DnDArgument : "expr" "clamp(mouse_y, 110, 670)"
/// @DnDArgument : "expr_1" "40"
/// @DnDArgument : "var" "y"
/// @DnDArgument : "var_1" "x"
y = clamp(mouse_y, 110, 670);
x = 40;