//%attributes = {"invisible":true}
// Headless compile-check entry point: MESSAGES OFF, then Compile project for
// the two macOS/intel targets; result written to /PACKAGE/compile.json.
MESSAGES OFF
var $options : Object
var $result : Object

$options:=New object("targets"; New collection("arm64_macOS_lib"; "x86_64_generic"))
$result:=Compile project($options)
File("/PACKAGE/compile.json").create()
File("/PACKAGE/compile.json").setText(JSON Stringify($result; *))
QUIT 4D
