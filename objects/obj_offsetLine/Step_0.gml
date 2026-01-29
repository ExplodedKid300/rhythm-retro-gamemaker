/// @DnDAction : YoYo Games.Common.Variable
/// @DnDVersion : 1
/// @DnDHash : 0A69E9CC
/// @DnDInput : 2
/// @DnDArgument : "expr" "mouse_x"
/// @DnDArgument : "expr_1" "385"
/// @DnDArgument : "var" "x"
/// @DnDArgument : "var_1" "y"
x = mouse_x;
y = 385;

/// @DnDAction : YoYo Games.Drawing.Set_Color
/// @DnDVersion : 1
/// @DnDHash : 389B8465
/// @DnDArgument : "color" "global.modeCol1[obj_control.currentMode]"
/// @DnDArgument : "alpha" "false"
draw_set_colour(global.modeCol1[obj_control.currentMode] & $ffffff);draw_set_alpha(1);