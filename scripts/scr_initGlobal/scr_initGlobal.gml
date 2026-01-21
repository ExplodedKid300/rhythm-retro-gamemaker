/// @DnDAction : YoYo Games.Common.Set_Global
/// @DnDVersion : 1
/// @DnDHash : 77EFA779
/// @DnDInput : 10
/// @DnDArgument : "value" "[0, 1, 10, 20, 50, 100, 200, 500]"
/// @DnDArgument : "value_1" "["NETHER","HYPER","MEGA","SUPER","ULTRA","EXTRA","GIGA","META"]"
/// @DnDArgument : "value_2" "[64,64,64,64,64,48,64,64]"
/// @DnDArgument : "value_3" "120"
/// @DnDArgument : "value_4" "[c_black, $FFB029FF, $FFE2B2FF, $FFFF0000, $FF94FF00, $FFD4FF99, $FF691899, c_red]"
/// @DnDArgument : "value_5" "[c_white, $FF220833, $FF43354C, $FF330000, $FF2C4C00, $FF3F4C2D, $FF110319, $FF06014C]"
/// @DnDArgument : "value_6" "[spr_mode0Nether, spr_mode1Hyper, spr_mode2Mega, spr_mode3Super, spr_mode4Ultra, spr_mode5Extra, spr_mode6Giga, spr_mode7Meta]"
/// @DnDArgument : "value_7" "[20, 30, 40, 50, 60, 70, 85, 100]"
/// @DnDArgument : "value_8" "[10, 12, 14, 16, 18, 20, 30, 45]"
/// @DnDArgument : "value_9" "135"
/// @DnDArgument : "var" "modeMul"
/// @DnDArgument : "var_1" "modeName"
/// @DnDArgument : "var_2" "animSpds"
/// @DnDArgument : "var_3" "BPM"
/// @DnDArgument : "var_4" "modeCol1"
/// @DnDArgument : "var_5" "modeCol2"
/// @DnDArgument : "var_6" "modeSpr"
/// @DnDArgument : "var_7" "modeUpVals"
/// @DnDArgument : "var_8" "modeDownVals"
/// @DnDArgument : "var_9" "travelDelay"
global.modeMul = [0, 1, 10, 20, 50, 100, 200, 500];
global.modeName = ["NETHER","HYPER","MEGA","SUPER","ULTRA","EXTRA","GIGA","META"];
global.animSpds = [64,64,64,64,64,48,64,64];
global.BPM = 120;
global.modeCol1 = [c_black, $FFB029FF, $FFE2B2FF, $FFFF0000, $FF94FF00, $FFD4FF99, $FF691899, c_red];
global.modeCol2 = [c_white, $FF220833, $FF43354C, $FF330000, $FF2C4C00, $FF3F4C2D, $FF110319, $FF06014C];
global.modeSpr = [spr_mode0Nether, spr_mode1Hyper, spr_mode2Mega, spr_mode3Super, spr_mode4Ultra, spr_mode5Extra, spr_mode6Giga, spr_mode7Meta];
global.modeUpVals = [20, 30, 40, 50, 60, 70, 85, 100];
global.modeDownVals = [10, 12, 14, 16, 18, 20, 30, 45];
global.travelDelay = 135;

/// @DnDAction : YoYo Games.Common.Function
/// @DnDVersion : 1
/// @DnDHash : 213210E2
/// @DnDInput : 2
/// @DnDArgument : "funcName" "frameToSpawn"
/// @DnDArgument : "arg" "_row"
/// @DnDArgument : "arg_1" "_bpm"
function frameToSpawn(_row, _bpm) {	/// @DnDAction : YoYo Games.Common.Return
	/// @DnDVersion : 1
	/// @DnDHash : 6806AD00
	/// @DnDParent : 213210E2
	/// @DnDArgument : "value" "(_row * (1/48) * (60/_bpm) * room_speed) - global.travelDelay"
	return (_row * (1/48) * (60/_bpm) * room_speed) - global.travelDelay;}

/// @DnDAction : YoYo Games.Drawing.Set_Color
/// @DnDVersion : 1
/// @DnDHash : 698365CB
/// @DnDDisabled : 1
/// @DnDArgument : "color" "$FF691899"
/// @DnDArgument : "alpha" "false"


/// @DnDAction : YoYo Games.Drawing.Set_Color
/// @DnDVersion : 1
/// @DnDHash : 7B77566E
/// @DnDDisabled : 1
/// @DnDArgument : "color" "$FF06014C"
/// @DnDArgument : "alpha" "false"