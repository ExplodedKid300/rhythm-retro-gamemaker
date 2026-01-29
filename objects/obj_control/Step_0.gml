/// @DnDAction : YoYo Games.Common.Variable
/// @DnDVersion : 1
/// @DnDHash : 1F95967F
/// @DnDArgument : "expr" "global.modeMul[obj_control.currentMode] + overflowMul"
/// @DnDArgument : "var" "modeMulVal"
modeMulVal = global.modeMul[obj_control.currentMode] + overflowMul;

/// @DnDAction : YoYo Games.Common.If_Expression
/// @DnDVersion : 1
/// @DnDHash : 16B8680C
/// @DnDArgument : "expr" "modeUpVal >= global.modeUpVals[currentMode]"
if(modeUpVal >= global.modeUpVals[currentMode]){	/// @DnDAction : YoYo Games.Audio.Play_Audio
	/// @DnDVersion : 1.1
	/// @DnDHash : 735ACE07
	/// @DnDParent : 16B8680C
	/// @DnDArgument : "soundid" "modeUp"
	/// @DnDSaveInfo : "soundid" "modeUp"
	audio_play_sound(modeUp, 0, 0, 1.0, undefined, 1.0);

	/// @DnDAction : YoYo Games.Audio.Audio_Set_Volume
	/// @DnDVersion : 1.1
	/// @DnDHash : 06FFC446
	/// @DnDParent : 16B8680C
	/// @DnDArgument : "sound" "audio"
	/// @DnDSaveInfo : "sound" "audio"
	audio_sound_gain(audio, 1, 0);

	/// @DnDAction : YoYo Games.Common.Variable
	/// @DnDVersion : 1
	/// @DnDHash : 68B0B747
	/// @DnDInput : 2
	/// @DnDParent : 16B8680C
	/// @DnDArgument : "var" "modeUpVal"
	/// @DnDArgument : "var_1" "modeDownVal"
	modeUpVal = 0;
	modeDownVal = 0;

	/// @DnDAction : YoYo Games.Common.If_Expression
	/// @DnDVersion : 1
	/// @DnDHash : 2267DDE8
	/// @DnDParent : 16B8680C
	/// @DnDArgument : "expr" "currentMode = 7"
	/// @DnDArgument : "not" "1"
	if(!(currentMode = 7)){	/// @DnDAction : YoYo Games.Common.Variable
		/// @DnDVersion : 1
		/// @DnDHash : 76A0E38D
		/// @DnDParent : 2267DDE8
		/// @DnDArgument : "expr" "1"
		/// @DnDArgument : "expr_relative" "1"
		/// @DnDArgument : "var" "currentMode"
		currentMode += 1;}

	/// @DnDAction : YoYo Games.Common.Else
	/// @DnDVersion : 1
	/// @DnDHash : 73063D2B
	/// @DnDParent : 16B8680C
	else{	/// @DnDAction : YoYo Games.Common.Variable
		/// @DnDVersion : 1
		/// @DnDHash : 7AF0C013
		/// @DnDParent : 73063D2B
		/// @DnDArgument : "expr" "1"
		/// @DnDArgument : "expr_relative" "1"
		/// @DnDArgument : "var" "overflowMul"
		overflowMul += 1;}}

/// @DnDAction : YoYo Games.Common.If_Expression
/// @DnDVersion : 1
/// @DnDHash : 5701F2A8
/// @DnDArgument : "expr" "modeDownVal >= global.modeDownVals[currentMode]"
if(modeDownVal >= global.modeDownVals[currentMode]){	/// @DnDAction : YoYo Games.Audio.Play_Audio
	/// @DnDVersion : 1.1
	/// @DnDHash : 7BCA36F3
	/// @DnDParent : 5701F2A8
	/// @DnDArgument : "soundid" "modeDown"
	/// @DnDSaveInfo : "soundid" "modeDown"
	audio_play_sound(modeDown, 0, 0, 1.0, undefined, 1.0);

	/// @DnDAction : YoYo Games.Common.Variable
	/// @DnDVersion : 1
	/// @DnDHash : 45645331
	/// @DnDInput : 2
	/// @DnDParent : 5701F2A8
	/// @DnDArgument : "var" "modeUpVal"
	/// @DnDArgument : "var_1" "modeDownVal"
	modeUpVal = 0;
	modeDownVal = 0;

	/// @DnDAction : YoYo Games.Common.If_Expression
	/// @DnDVersion : 1
	/// @DnDHash : 57FDBA05
	/// @DnDParent : 5701F2A8
	/// @DnDArgument : "expr" "currentMode = 0"
	/// @DnDArgument : "not" "1"
	if(!(currentMode = 0)){	/// @DnDAction : YoYo Games.Common.Variable
		/// @DnDVersion : 1
		/// @DnDHash : 4D817070
		/// @DnDInput : 2
		/// @DnDParent : 57FDBA05
		/// @DnDArgument : "expr" "-1"
		/// @DnDArgument : "expr_relative" "1"
		/// @DnDArgument : "var" "currentMode"
		/// @DnDArgument : "var_1" "overflowMul"
		currentMode += -1;
		overflowMul = 0;
	
		/// @DnDAction : YoYo Games.Audio.Audio_Set_Volume
		/// @DnDVersion : 1.1
		/// @DnDHash : 7D161580
		/// @DnDParent : 57FDBA05
		/// @DnDArgument : "sound" "audio"
		/// @DnDArgument : "volume" "0"
		/// @DnDSaveInfo : "sound" "audio"
		audio_sound_gain(audio, 0, 0);}

	/// @DnDAction : YoYo Games.Common.Else
	/// @DnDVersion : 1
	/// @DnDHash : 277B28B1
	/// @DnDParent : 5701F2A8
	else{	/// @DnDAction : YoYo Games.Common.If_Expression
		/// @DnDVersion : 1
		/// @DnDHash : 37040F39
		/// @DnDParent : 277B28B1
		/// @DnDArgument : "expr" "currentMode = -1"
		if(currentMode = -1){	/// @DnDAction : YoYo Games.Audio.Stop_All_Audio
			/// @DnDVersion : 1
			/// @DnDHash : 579773C4
			/// @DnDParent : 37040F39
			audio_stop_all();
		
			/// @DnDAction : YoYo Games.Common.Variable
			/// @DnDVersion : 1
			/// @DnDHash : 4DB51F8D
			/// @DnDParent : 37040F39
			/// @DnDArgument : "expr" "infinity"
			/// @DnDArgument : "var" "obj_noteSpawn.nextDotIndex"
			obj_noteSpawn.nextDotIndex = infinity;}}}