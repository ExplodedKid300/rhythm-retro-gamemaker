/// @DnDAction : YoYo Games.Instances.Sprite_Image_Alpha
/// @DnDVersion : 1
/// @DnDHash : 4CAC533A
/// @DnDArgument : "alpha" "0.5"
image_alpha = 0.5;

/// @DnDAction : YoYo Games.Common.Variable
/// @DnDVersion : 1
/// @DnDHash : 498E1B20
/// @DnDArgument : "expr" "(global.animSpds[obj_control.currentMode]/room_speed) * (global.BPM/120)"
/// @DnDArgument : "var" "image_speed"
image_speed = (global.animSpds[obj_control.currentMode]/room_speed) * (global.BPM/120);

/// @DnDAction : YoYo Games.Common.Variable
/// @DnDVersion : 1
/// @DnDHash : 59DD6C7C
/// @DnDArgument : "expr" "global.modeSpr[obj_control.currentMode]"
/// @DnDArgument : "var" "sprite_index"
sprite_index = global.modeSpr[obj_control.currentMode];