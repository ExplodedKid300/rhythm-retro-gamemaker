/// @DnDAction : YoYo Games.Common.Variable
/// @DnDVersion : 1
/// @DnDHash : 3323A517
/// @DnDComment : Note spawning
/// @DnDArgument : "expr" "rowSpeed / game_get_speed(gamespeed_fps)"
/// @DnDArgument : "expr_relative" "1"
/// @DnDArgument : "var" "currentRow"
currentRow += rowSpeed / game_get_speed(gamespeed_fps);

/// @DnDAction : YoYo Games.Common.If_Expression
/// @DnDVersion : 1
/// @DnDHash : 2E6088CC
/// @DnDArgument : "expr" "bpmIndex + 1 < array_length(chartData.bpms)"
if(bpmIndex + 1 < array_length(chartData.bpms)){	/// @DnDAction : YoYo Games.Common.Temp_Variable
	/// @DnDVersion : 1
	/// @DnDHash : 7EB946F7
	/// @DnDParent : 2E6088CC
	/// @DnDArgument : "var" "nextBpmData"
	/// @DnDArgument : "value" "chartData.bpms[bpmIndex + 1]"
	var nextBpmData = chartData.bpms[bpmIndex + 1];

	/// @DnDAction : YoYo Games.Common.If_Expression
	/// @DnDVersion : 1
	/// @DnDHash : 6FE606AA
	/// @DnDParent : 2E6088CC
	/// @DnDArgument : "expr" "currentRow >= nextBpmData.row"
	if(currentRow >= nextBpmData.row){	/// @DnDAction : YoYo Games.Common.Variable
		/// @DnDVersion : 1
		/// @DnDHash : 38ABE942
		/// @DnDParent : 6FE606AA
		/// @DnDArgument : "expr" "1"
		/// @DnDArgument : "expr_relative" "1"
		/// @DnDArgument : "var" "bpmIndex"
		bpmIndex += 1;
	
		/// @DnDAction : YoYo Games.Common.Temp_Variable
		/// @DnDVersion : 1
		/// @DnDHash : 51884EC0
		/// @DnDParent : 6FE606AA
		/// @DnDArgument : "var" "newBPM"
		/// @DnDArgument : "value" "nextBpmData.bpm"
		var newBPM = nextBpmData.bpm;
	
		/// @DnDAction : YoYo Games.Common.Variable
		/// @DnDVersion : 1
		/// @DnDHash : 31ACFB68
		/// @DnDParent : 6FE606AA
		/// @DnDArgument : "expr" "newBPM"
		/// @DnDArgument : "var" "global.BPM"
		global.BPM = newBPM;
	
		/// @DnDAction : YoYo Games.Common.Variable
		/// @DnDVersion : 1
		/// @DnDHash : 1191A014
		/// @DnDParent : 6FE606AA
		/// @DnDArgument : "expr" "(newBPM / 60) * 48"
		/// @DnDArgument : "var" "rowSpeed"
		rowSpeed = (newBPM / 60) * 48;
	
		/// @DnDAction : YoYo Games.Common.Variable
		/// @DnDVersion : 1
		/// @DnDHash : 381EB417
		/// @DnDParent : 6FE606AA
		/// @DnDArgument : "expr" "(136 / 60) * rowSpeed"
		/// @DnDArgument : "var" "spawnOffsetRows"
		spawnOffsetRows = (136 / 60) * rowSpeed;}}

/// @DnDAction : YoYo Games.Common.If_Expression
/// @DnDVersion : 1
/// @DnDHash : 021C5A36
/// @DnDArgument : "expr" "!musicStart && currentRow >= 0"
if(!musicStart && currentRow >= 0){	/// @DnDAction : YoYo Games.Audio.Play_Audio
	/// @DnDVersion : 1.1
	/// @DnDHash : 040D62D9
	/// @DnDComment : Start Music
	/// @DnDParent : 021C5A36
	/// @DnDArgument : "target" "track"
	/// @DnDArgument : "soundid" "audio"
	/// @DnDArgument : "offset" "1.07"
	/// @DnDSaveInfo : "soundid" "audio"
	track = audio_play_sound(audio, 0, 0, 1.0, 1.07, 1.0);

	/// @DnDAction : YoYo Games.Common.Variable
	/// @DnDVersion : 1
	/// @DnDHash : 486A8B61
	/// @DnDParent : 021C5A36
	/// @DnDArgument : "expr" "true"
	/// @DnDArgument : "var" "musicStart"
	musicStart = true;}

/// @DnDAction : YoYo Games.Common.If_Expression
/// @DnDVersion : 1
/// @DnDHash : 25CFB561
/// @DnDArgument : "expr" "nextDotIndex < array_length(chartData.dots)"
if(nextDotIndex < array_length(chartData.dots)){	/// @DnDAction : YoYo Games.Common.Temp_Variable
	/// @DnDVersion : 1
	/// @DnDHash : 12BF987E
	/// @DnDParent : 25CFB561
	/// @DnDArgument : "var" "nextDot"
	/// @DnDArgument : "value" "chartData.dots[nextDotIndex]"
	var nextDot = chartData.dots[nextDotIndex];

	/// @DnDAction : YoYo Games.Common.Temp_Variable
	/// @DnDVersion : 1
	/// @DnDHash : 16B64AA9
	/// @DnDParent : 25CFB561
	/// @DnDArgument : "var" "spawnThreshold"
	/// @DnDArgument : "value" "(nextDot.row + chartOffsetRows) - spawnOffsetRows"
	var spawnThreshold = (nextDot.row + chartOffsetRows) - spawnOffsetRows;

	/// @DnDAction : YoYo Games.Common.If_Expression
	/// @DnDVersion : 1
	/// @DnDHash : 579C46E0
	/// @DnDParent : 25CFB561
	/// @DnDArgument : "expr" "currentRow >= spawnThreshold"
	if(currentRow >= spawnThreshold){	/// @DnDAction : YoYo Games.Instances.Create_Instance
		/// @DnDVersion : 1
		/// @DnDHash : 54B8D522
		/// @DnDParent : 579C46E0
		/// @DnDArgument : "xpos" "1400"
		/// @DnDArgument : "ypos" "nextDot.pos"
		/// @DnDArgument : "var" "n"
		/// @DnDArgument : "var_temp" "1"
		/// @DnDArgument : "objectid" "obj_dot"
		/// @DnDArgument : "layer" ""dots""
		/// @DnDSaveInfo : "objectid" "obj_dot"
		var n = instance_create_layer(1400, nextDot.pos, "dots", obj_dot);
	
		/// @DnDAction : YoYo Games.Common.Variable
		/// @DnDVersion : 1
		/// @DnDHash : 3F2A337F
		/// @DnDInput : 2
		/// @DnDParent : 579C46E0
		/// @DnDArgument : "expr" "nextDot.type"
		/// @DnDArgument : "expr_1" "nextDot.row"
		/// @DnDArgument : "var" "n.noteType"
		/// @DnDArgument : "var_1" "n.targetRow"
		n.noteType = nextDot.type;
		n.targetRow = nextDot.row;
	
		/// @DnDAction : YoYo Games.Common.Variable
		/// @DnDVersion : 1
		/// @DnDHash : 38C472CB
		/// @DnDParent : 579C46E0
		/// @DnDArgument : "expr" "1"
		/// @DnDArgument : "expr_relative" "1"
		/// @DnDArgument : "var" "nextDotIndex"
		nextDotIndex += 1;}}