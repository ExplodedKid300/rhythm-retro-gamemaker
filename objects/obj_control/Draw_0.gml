/// @DnDAction : YoYo Games.Common.Temp_Variable
/// @DnDVersion : 1
/// @DnDHash : 13B22B57
/// @DnDInput : 11
/// @DnDArgument : "var" "md"
/// @DnDArgument : "value" """"
/// @DnDArgument : "var_1" "mu"
/// @DnDArgument : "value_1" """"
/// @DnDArgument : "var_2" "m"
/// @DnDArgument : "value_2" "1"
/// @DnDArgument : "var_3" "s"
/// @DnDArgument : "value_3" "string(round(lerpScore))"
/// @DnDArgument : "var_4" "v"
/// @DnDArgument : "value_4" "100"
/// @DnDArgument : "var_5" "t"
/// @DnDArgument : "value_5" """"
/// @DnDArgument : "var_6" "u"
/// @DnDArgument : "value_6" """"
/// @DnDArgument : "var_7" "c1"
/// @DnDArgument : "value_7" "global.modeCol1[currentMode]"
/// @DnDArgument : "var_8" "c2"
/// @DnDArgument : "value_8" "global.modeCol2[currentMode]"
/// @DnDArgument : "var_9" "mo"
/// @DnDArgument : "value_9" """"
/// @DnDArgument : "var_10" "mt"
/// @DnDArgument : "value_10" "["", " - Autoplay", " - Watch"]"
var md = "";
var mu = "";
var m = 1;
var s = string(round(lerpScore));
var v = 100;
var t = "";
var u = "";
var c1 = global.modeCol1[currentMode];
var c2 = global.modeCol2[currentMode];
var mo = "";
var mt = ["", " - Autoplay", " - Watch"];

/// @DnDAction : YoYo Games.Common.Temp_Variable
/// @DnDVersion : 1
/// @DnDHash : 583A6730
/// @DnDComment : Mode Up Text
/// @DnDArgument : "var" "mu"
/// @DnDArgument : "value" "obj_control.currentMode > 6 ? "MULTI +" : global.modeName[obj_control.currentMode+1]"
var mu = obj_control.currentMode > 6 ? "MULTI +" : global.modeName[obj_control.currentMode+1];

/// @DnDAction : YoYo Games.Common.Temp_Variable
/// @DnDVersion : 1
/// @DnDHash : 2F056CF6
/// @DnDComment : Mode Down Text
/// @DnDArgument : "var" "md"
/// @DnDArgument : "value" "obj_control.currentMode < 1 ? "RESET" : global.modeName[obj_control.currentMode-1]"
var md = obj_control.currentMode < 1 ? "RESET" : global.modeName[obj_control.currentMode-1];

/// @DnDAction : YoYo Games.Common.Temp_Variable
/// @DnDVersion : 1
/// @DnDHash : 79AA7530
/// @DnDComment : Score Multiplier Text
/// @DnDInput : 2
/// @DnDArgument : "var" "m"
/// @DnDArgument : "value" "string_format(modeMulVal, 4, 0)"
/// @DnDArgument : "var_1" "v"
/// @DnDArgument : "value_1" "string_format(dotScore, 4, 0)"
var m = string_format(modeMulVal, 4, 0);
var v = string_format(dotScore, 4, 0);

/// @DnDAction : YoYo Games.Common.Variable
/// @DnDVersion : 1
/// @DnDHash : 1C708C39
/// @DnDInput : 2
/// @DnDArgument : "expr" "string_replace_all(m, " ", "0")"
/// @DnDArgument : "expr_1" "string_replace_all(v, " ", "0")"
/// @DnDArgument : "var" "m"
/// @DnDArgument : "var_1" "v"
m = string_replace_all(m, " ", "0");
v = string_replace_all(v, " ", "0");

/// @DnDAction : YoYo Games.Common.Temp_Variable
/// @DnDVersion : 1
/// @DnDHash : 2AFA9AB8
/// @DnDComment : Title Text
/// @DnDArgument : "var" "t"
/// @DnDArgument : "value" ""DragonForce - Through The Fire and The Flames""
var t = "DragonForce - Through The Fire and The Flames";

/// @DnDAction : YoYo Games.Common.Temp_Variable
/// @DnDVersion : 1
/// @DnDHash : 276F86B5
/// @DnDArgument : "var" "un"
/// @DnDArgument : "value" ""ExplodedKid""
var un = "ExplodedKid";

/// @DnDAction : YoYo Games.Common.Temp_Variable
/// @DnDVersion : 1
/// @DnDHash : 53872EB6
/// @DnDArgument : "var" "mo"
/// @DnDArgument : "value" "mt[obj_paddle.test]"
var mo = mt[obj_paddle.test];

/// @DnDAction : YoYo Games.Common.Temp_Variable
/// @DnDVersion : 1
/// @DnDHash : 77474A25
/// @DnDArgument : "var" "u"
/// @DnDArgument : "value" "$"{un}{mo}""
var u = $"{un}{mo}";

/// @DnDAction : YoYo Games.Common.Temp_Variable
/// @DnDVersion : 1
/// @DnDHash : 45A7DF1F
/// @DnDComment : Score Text
/// @DnDArgument : "var" "s"
/// @DnDArgument : "value" "string_format(lerpScore, 10, 0)"
var s = string_format(lerpScore, 10, 0);

/// @DnDAction : YoYo Games.Common.Variable
/// @DnDVersion : 1
/// @DnDHash : 5F5B7178
/// @DnDArgument : "expr" "string_replace_all(s, " ", "0")"
/// @DnDArgument : "var" "s"
s = string_replace_all(s, " ", "0");

/// @DnDAction : YoYo Games.Drawing.Set_Font
/// @DnDVersion : 1
/// @DnDHash : 2F502A2A
/// @DnDArgument : "font" "ft_bitTrip"
/// @DnDSaveInfo : "font" "ft_bitTrip"
draw_set_font(ft_bitTrip);

/// @DnDAction : YoYo Games.Drawing.Set_Alignment
/// @DnDVersion : 1.1
/// @DnDHash : 0C9FDFB7
/// @DnDArgument : "valign" "fa_middle"
draw_set_halign(fa_left);
draw_set_valign(fa_middle);

/// @DnDAction : YoYo Games.Drawing.Set_Color
/// @DnDVersion : 1
/// @DnDHash : 1C19C2E5
/// @DnDArgument : "color" "c2"
/// @DnDArgument : "alpha" "false"
draw_set_colour(c2 & $ffffff);draw_set_alpha(1);

/// @DnDAction : YoYo Games.Drawing.Draw_Rectangle
/// @DnDVersion : 1
/// @DnDHash : 67A6FEFD
/// @DnDArgument : "x2" "1370"
/// @DnDArgument : "y2" "770"
/// @DnDArgument : "fill" "1"
draw_rectangle(0, 0, 1370, 770, 0);

/// @DnDAction : YoYo Games.Drawing.Set_Color
/// @DnDVersion : 1
/// @DnDHash : 37B60434
/// @DnDArgument : "color" "c1"
/// @DnDArgument : "alpha" "false"
draw_set_colour(c1 & $ffffff);draw_set_alpha(1);

/// @DnDAction : YoYo Games.Drawing.Draw_Value_Transformed
/// @DnDVersion : 1
/// @DnDHash : 129415B8
/// @DnDArgument : "x" "50"
/// @DnDArgument : "y" "35"
/// @DnDArgument : "xscale" "3"
/// @DnDArgument : "yscale" "3"
/// @DnDArgument : "caption" "mu"
draw_text_transformed(50, 35, string(mu) + "", 3, 3, 0);

/// @DnDAction : YoYo Games.Drawing.Draw_Value_Transformed
/// @DnDVersion : 1
/// @DnDHash : 613DBFCB
/// @DnDArgument : "x" "50"
/// @DnDArgument : "y" "750"
/// @DnDArgument : "xscale" "3"
/// @DnDArgument : "yscale" "3"
/// @DnDArgument : "caption" "md"
draw_text_transformed(50, 750, string(md) + "", 3, 3, 0);

/// @DnDAction : YoYo Games.Drawing.Draw_Value_Transformed
/// @DnDVersion : 1
/// @DnDHash : 0A83CB6E
/// @DnDArgument : "x" "50"
/// @DnDArgument : "y" "683"
/// @DnDArgument : "xscale" "2"
/// @DnDArgument : "yscale" "2"
/// @DnDArgument : "caption" "string_upper(t)"
draw_text_transformed(50, 683, string(string_upper(t)) + "", 2, 2, 0);

/// @DnDAction : YoYo Games.Drawing.Draw_Value_Transformed
/// @DnDVersion : 1
/// @DnDHash : 73D9DA7B
/// @DnDArgument : "x" "50"
/// @DnDArgument : "y" "100"
/// @DnDArgument : "xscale" "2"
/// @DnDArgument : "yscale" "2"
/// @DnDArgument : "caption" "string_upper(u)"
draw_text_transformed(50, 100, string(string_upper(u)) + "", 2, 2, 0);

/// @DnDAction : YoYo Games.Drawing.Set_Alignment
/// @DnDVersion : 1.1
/// @DnDHash : 3796F7BA
/// @DnDArgument : "halign" "fa_right"
/// @DnDArgument : "valign" "fa_middle"
draw_set_halign(fa_right);
draw_set_valign(fa_middle);

/// @DnDAction : YoYo Games.Drawing.Draw_Value_Transformed
/// @DnDVersion : 1
/// @DnDHash : 1A98D335
/// @DnDArgument : "x" "1326"
/// @DnDArgument : "y" "750"
/// @DnDArgument : "xscale" "3"
/// @DnDArgument : "yscale" "3"
/// @DnDArgument : "caption" "$"{v} x {m}""
draw_text_transformed(1326, 750, string($"{v} x {m}") + "", 3, 3, 0);

/// @DnDAction : YoYo Games.Drawing.Draw_Value_Transformed
/// @DnDVersion : 1
/// @DnDHash : 7B53C993
/// @DnDArgument : "x" "1326"
/// @DnDArgument : "y" "35"
/// @DnDArgument : "xscale" "3"
/// @DnDArgument : "yscale" "3"
/// @DnDArgument : "caption" "s"
draw_text_transformed(1326, 35, string(s) + "", 3, 3, 0);

/// @DnDAction : YoYo Games.Drawing.Draw_Sprite_Transformed
/// @DnDVersion : 1
/// @DnDHash : 68B327FF
/// @DnDComment : Mode Up Bar BG
/// @DnDArgument : "x" "50"
/// @DnDArgument : "y" "60"
/// @DnDArgument : "xscale" "127"
/// @DnDArgument : "yscale" "2"
/// @DnDArgument : "sprite" "Sprite9"
/// @DnDArgument : "col" "c1"
/// @DnDSaveInfo : "sprite" "Sprite9"
draw_sprite_ext(Sprite9, 0, 50, 60, 127, 2, 0, c1 & $ffffff, 1);

/// @DnDAction : YoYo Games.Drawing.Draw_Sprite_Transformed
/// @DnDVersion : 1
/// @DnDHash : 0C1D924F
/// @DnDComment : Mode Down Bar BG
/// @DnDArgument : "x" "50"
/// @DnDArgument : "y" "700"
/// @DnDArgument : "xscale" "127"
/// @DnDArgument : "yscale" "2"
/// @DnDArgument : "sprite" "Sprite9"
/// @DnDArgument : "col" "c1"
/// @DnDSaveInfo : "sprite" "Sprite9"
draw_sprite_ext(Sprite9, 0, 50, 700, 127, 2, 0, c1 & $ffffff, 1);

/// @DnDAction : YoYo Games.Drawing.Draw_Sprite_Transformed
/// @DnDVersion : 1
/// @DnDHash : 3BB410B0
/// @DnDComment : Mode Up Bar
/// @DnDArgument : "x" "53"
/// @DnDArgument : "y" "63"
/// @DnDArgument : "xscale" "displayModeUpWidth"
/// @DnDArgument : "yscale" "1.4"
/// @DnDArgument : "sprite" "Sprite9"
/// @DnDArgument : "col" "c2"
/// @DnDSaveInfo : "sprite" "Sprite9"
draw_sprite_ext(Sprite9, 0, 53, 63, displayModeUpWidth, 1.4, 0, c2 & $ffffff, 1);

/// @DnDAction : YoYo Games.Drawing.Draw_Sprite_Transformed
/// @DnDVersion : 1
/// @DnDHash : 6CBF1941
/// @DnDComment : Mode Down Bar
/// @DnDArgument : "x" "53"
/// @DnDArgument : "y" "703"
/// @DnDArgument : "xscale" "displayModeDownWidth"
/// @DnDArgument : "yscale" "1.4"
/// @DnDArgument : "sprite" "Sprite9"
/// @DnDArgument : "col" "c2"
/// @DnDSaveInfo : "sprite" "Sprite9"
draw_sprite_ext(Sprite9, 0, 53, 703, displayModeDownWidth, 1.4, 0, c2 & $ffffff, 1);