/// @DnDAction : YoYo Games.Common.Variable
/// @DnDVersion : 1
/// @DnDHash : 026851D8
/// @DnDArgument : "var" "test"
test = 0;

/// @DnDAction : YoYo Games.Common.Variable
/// @DnDVersion : 1
/// @DnDHash : 69CA2A16
/// @DnDInput : 2
/// @DnDArgument : "expr" "obj_noteSpawn.chartData.dots"
/// @DnDArgument : "var" "chartDots"
/// @DnDArgument : "var_1" "dotIndex"
chartDots = obj_noteSpawn.chartData.dots;
dotIndex = 0;

/// @DnDAction : YoYo Games.Common.If_Expression
/// @DnDVersion : 1
/// @DnDHash : 2C2297F5
/// @DnDArgument : "expr" "test == 2"
if(test == 2){	/// @DnDAction : YoYo Games.Instances.Sprite_Scale
	/// @DnDVersion : 1
	/// @DnDHash : 121A811C
	/// @DnDParent : 2C2297F5
	/// @DnDArgument : "yscale" "64"
	image_xscale = 1;image_yscale = 64;}

/// @DnDAction : YoYo Games.Common.Else
/// @DnDVersion : 1
/// @DnDHash : 1929DF0E
else{	/// @DnDAction : YoYo Games.Instances.Sprite_Scale
	/// @DnDVersion : 1
	/// @DnDHash : 4D88194A
	/// @DnDParent : 1929DF0E
	/// @DnDArgument : "yscale" "6"
	image_xscale = 1;image_yscale = 6;}