/// @DnDAction : YoYo Games.Common.Variable
/// @DnDVersion : 1
/// @DnDHash : 33DC4824
/// @DnDArgument : "expr" "1"
/// @DnDArgument : "var" "tran"
tran = 1;

/// @DnDAction : YoYo Games.Common.Variable
/// @DnDVersion : 1
/// @DnDHash : 7DE60032
/// @DnDArgument : "expr" ""-  DANGER""
/// @DnDArgument : "var" "text"
text = "-  DANGER";

/// @DnDAction : YoYo Games.Miscellaneous.Debug_Show_Message
/// @DnDVersion : 1
/// @DnDHash : 0209FD09
/// @DnDArgument : "msg" "$"Spawned {text}""
show_debug_message(string($"Spawned {text}"));