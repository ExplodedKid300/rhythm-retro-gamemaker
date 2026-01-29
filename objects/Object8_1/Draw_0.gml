/// @DnDAction : YoYo Games.Drawing.Set_Font
/// @DnDVersion : 1
/// @DnDHash : 041F4AAE
/// @DnDArgument : "font" "ft_bitTrip"
/// @DnDSaveInfo : "font" "ft_bitTrip"
draw_set_font(ft_bitTrip);

/// @DnDAction : YoYo Games.Drawing.Set_Color
/// @DnDVersion : 1
/// @DnDHash : 27EF7121
/// @DnDArgument : "color" "global.modeCol1[obj_control.currentMode]"
/// @DnDArgument : "alpha" "false"
draw_set_colour(global.modeCol1[obj_control.currentMode] & $ffffff);draw_set_alpha(1);

/// @DnDAction : YoYo Games.Drawing.Set_Alpha
/// @DnDVersion : 1
/// @DnDHash : 72D977B0
/// @DnDArgument : "alpha" "tran"
draw_set_alpha(tran);

/// @DnDAction : YoYo Games.Drawing.Set_Alignment
/// @DnDVersion : 1.1
/// @DnDHash : 31111262
/// @DnDArgument : "valign" "fa_middle"
draw_set_halign(fa_left);
draw_set_valign(fa_middle);

/// @DnDAction : YoYo Games.Drawing.Draw_Value_Transformed
/// @DnDVersion : 1
/// @DnDHash : 1ACFC9FC
/// @DnDArgument : "x" "x"
/// @DnDArgument : "y" "y"
/// @DnDArgument : "caption" "text"
draw_text_transformed(x, y, string(text) + "", 1, 1, 0);