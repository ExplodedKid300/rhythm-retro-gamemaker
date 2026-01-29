/// @DnDAction : YoYo Games.Common.Temp_Variable
/// @DnDVersion : 1
/// @DnDHash : 75244E23
/// @DnDComment : file paths
/// @DnDInput : 3
/// @DnDArgument : "var" "dir"
/// @DnDArgument : "value" ""charts/""
/// @DnDArgument : "var_1" "file"
/// @DnDArgument : "value_1" ""DragonForce - Through The Fire And Flames (SILENCE PLAYER) [Far Beyond Reality]_y""
/// @DnDArgument : "var_2" "ext"
/// @DnDArgument : "value_2" "".rrchart""
var dir = "charts/";
var file = "DragonForce - Through The Fire And Flames (SILENCE PLAYER) [Far Beyond Reality]_y";
var ext = ".rrchart";

/// @DnDAction : YoYo Games.Common.Variable
/// @DnDVersion : 1
/// @DnDHash : 79D0FAF3
/// @DnDInput : 2
/// @DnDArgument : "expr" "undefined"
/// @DnDArgument : "var" "track"
/// @DnDArgument : "var_1" "bpmIndex"
track = undefined;
bpmIndex = 0;

/// @DnDAction : YoYo Games.Common.Temp_Variable
/// @DnDVersion : 1
/// @DnDHash : 05F7F6ED
/// @DnDArgument : "var" "fullPath"
/// @DnDArgument : "value" "$"{dir}{file}{ext}""
var fullPath = $"{dir}{file}{ext}";

/// @DnDAction : YoYo Games.Common.If_Expression
/// @DnDVersion : 1
/// @DnDHash : 4743995C
/// @DnDComment : load chart file
/// @DnDArgument : "expr" "file_exists(fullPath)"
if(file_exists(fullPath)){	/// @DnDAction : YoYo Games.Common.Temp_Variable
	/// @DnDVersion : 1
	/// @DnDHash : 048BBE55
	/// @DnDParent : 4743995C
	/// @DnDArgument : "var" "buffer"
	/// @DnDArgument : "value" "buffer_load(fullPath)"
	var buffer = buffer_load(fullPath);

	/// @DnDAction : YoYo Games.Common.Temp_Variable
	/// @DnDVersion : 1
	/// @DnDHash : 75BC9CE5
	/// @DnDParent : 4743995C
	/// @DnDArgument : "var" "jsonString"
	/// @DnDArgument : "value" "buffer_read(buffer, buffer_string)"
	var jsonString = buffer_read(buffer, buffer_string);

	/// @DnDAction : YoYo Games.Common.Function_Call
	/// @DnDVersion : 1
	/// @DnDHash : 725D6E0B
	/// @DnDParent : 4743995C
	/// @DnDArgument : "function" "buffer_delete"
	/// @DnDArgument : "arg" "buffer"
	buffer_delete(buffer);

	/// @DnDAction : YoYo Games.Common.Variable
	/// @DnDVersion : 1
	/// @DnDHash : 366AB43A
	/// @DnDParent : 4743995C
	/// @DnDArgument : "expr" "json_parse(jsonString)"
	/// @DnDArgument : "var" "chartData"
	chartData = json_parse(jsonString);

	/// @DnDAction : YoYo Games.Common.Variable
	/// @DnDVersion : 1
	/// @DnDHash : 47515E82
	/// @DnDComment : Initialize tracking variables
	/// @DnDInput : 3
	/// @DnDParent : 4743995C
	/// @DnDArgument : "expr_2" "false"
	/// @DnDArgument : "var" "currentRow"
	/// @DnDArgument : "var_1" "nextDotIndex"
	/// @DnDArgument : "var_2" "musicStart"
	currentRow = 0;
	nextDotIndex = 0;
	musicStart = false;

	/// @DnDAction : YoYo Games.Common.Temp_Variable
	/// @DnDVersion : 1
	/// @DnDHash : 28671B89
	/// @DnDParent : 4743995C
	/// @DnDArgument : "var" "chartOffset"
	/// @DnDArgument : "value" "chartData.offset"
	var chartOffset = chartData.offset;

	/// @DnDAction : YoYo Games.Common.Temp_Variable
	/// @DnDVersion : 1
	/// @DnDHash : 1F697BDB
	/// @DnDComment : Timing math; rowSpeed = How many rows pass in 1 second; Formula: (BPM / 60 seconds) * 48 rows per beat
	/// @DnDParent : 4743995C
	/// @DnDArgument : "var" "currentBPM"
	/// @DnDArgument : "value" "chartData.bpms[0].bpm"
	var currentBPM = chartData.bpms[0].bpm;

	/// @DnDAction : YoYo Games.Common.Variable
	/// @DnDVersion : 1
	/// @DnDHash : 344E5124
	/// @DnDParent : 4743995C
	/// @DnDArgument : "expr" "currentBPM"
	/// @DnDArgument : "var" "global.BPM"
	global.BPM = currentBPM;

	/// @DnDAction : YoYo Games.Common.Variable
	/// @DnDVersion : 1
	/// @DnDHash : 05E871BF
	/// @DnDParent : 4743995C
	/// @DnDArgument : "expr" "(currentBPM / 60) * 48"
	/// @DnDArgument : "var" "rowSpeed"
	rowSpeed = (currentBPM / 60) * 48;

	/// @DnDAction : YoYo Games.Common.Variable
	/// @DnDVersion : 1
	/// @DnDHash : 0EF69971
	/// @DnDParent : 4743995C
	/// @DnDArgument : "expr" "chartData.offset * rowSpeed"
	/// @DnDArgument : "var" "chartOffsetRows"
	chartOffsetRows = chartData.offset * rowSpeed;

	/// @DnDAction : YoYo Games.Common.Variable
	/// @DnDVersion : 1
	/// @DnDHash : 5D478A2E
	/// @DnDComment : Offset math
	/// @DnDParent : 4743995C
	/// @DnDArgument : "expr" "(136 / 60) * rowSpeed"
	/// @DnDArgument : "var" "spawnOffsetRows"
	spawnOffsetRows = (136 / 60) * rowSpeed;

	/// @DnDAction : YoYo Games.Common.Variable
	/// @DnDVersion : 1
	/// @DnDHash : 06FDDFC7
	/// @DnDParent : 4743995C
	/// @DnDArgument : "expr" "-spawnOffsetRows"
	/// @DnDArgument : "var" "currentRow"
	currentRow = -spawnOffsetRows;}

/// @DnDAction : YoYo Games.Common.Else
/// @DnDVersion : 1
/// @DnDHash : 32D4433A
else{	/// @DnDAction : YoYo Games.Miscellaneous.Debug_Show_Message
	/// @DnDVersion : 1
	/// @DnDHash : 35B869EB
	/// @DnDParent : 32D4433A
	/// @DnDArgument : "msg" ""Critical Error: Chart file not found!""
	show_debug_message(string("Critical Error: Chart file not found!"));

	/// @DnDAction : YoYo Games.Common.Exit_Event
	/// @DnDVersion : 1
	/// @DnDHash : 7BE1C42E
	/// @DnDParent : 32D4433A
	exit;}