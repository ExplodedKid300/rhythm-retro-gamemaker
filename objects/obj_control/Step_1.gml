/// @DnDAction : YoYo Games.Common.Temp_Variable
/// @DnDVersion : 1
/// @DnDHash : 1B93A514
/// @DnDInput : 2
/// @DnDArgument : "var" "targetUp"
/// @DnDArgument : "value" "maxBarWidth * (modeUpVal / global.modeUpVals[currentMode])"
/// @DnDArgument : "var_1" "targetDown"
/// @DnDArgument : "value_1" "maxBarWidth * (modeDownVal / global.modeDownVals[currentMode])"
var targetUp = maxBarWidth * (modeUpVal / global.modeUpVals[currentMode]);
var targetDown = maxBarWidth * (modeDownVal / global.modeDownVals[currentMode]);

/// @DnDAction : YoYo Games.Common.Variable
/// @DnDVersion : 1
/// @DnDHash : 5FB5BDA9
/// @DnDInput : 3
/// @DnDArgument : "expr" "lerp(displayModeUpWidth, targetUp, lerpVal)"
/// @DnDArgument : "expr_1" "lerp(displayModeDownWidth, targetDown, lerpVal)"
/// @DnDArgument : "expr_2" "lerp(lerpScore, playerScore, 0.5)"
/// @DnDArgument : "var" "displayModeUpWidth"
/// @DnDArgument : "var_1" "displayModeDownWidth"
/// @DnDArgument : "var_2" "lerpScore"
displayModeUpWidth = lerp(displayModeUpWidth, targetUp, lerpVal);
displayModeDownWidth = lerp(displayModeDownWidth, targetDown, lerpVal);
lerpScore = lerp(lerpScore, playerScore, 0.5);