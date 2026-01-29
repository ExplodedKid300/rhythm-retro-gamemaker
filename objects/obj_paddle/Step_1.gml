/// @DnDAction : YoYo Games.Common.Variable
/// @DnDVersion : 1
/// @DnDHash : 0438870C
/// @DnDArgument : "expr" "dotIndex > array_length(chartDots)-1 ? 385 : chartDots[dotIndex].pos"
/// @DnDArgument : "var" "targetPos"
targetPos = dotIndex > array_length(chartDots)-1 ? 385 : chartDots[dotIndex].pos;

/// @DnDAction : YoYo Games.Common.Variable
/// @DnDVersion : 1
/// @DnDHash : 6A79F3BE
/// @DnDArgument : "expr" "lerp(y, targetPos, 0.7)"
/// @DnDArgument : "var" "posVal"
posVal = lerp(y, targetPos, 0.7);