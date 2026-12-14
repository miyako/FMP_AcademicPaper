//%attributes = {"invisible":true}
// テキスト書出 equivalent: one 参考文献形式 citation per article, CR-separated,
// written as UTF-8. Returns the number of citations written.
#DECLARE($sel : 4D.EntitySelection; $path : Text) : Integer

var $e : Object
var $out : Text
var $f : 4D.File
var $n : Integer

// $path may arrive POSIX ("/...", the default File()/Folder() expect) or as a
// system-style path (":" separators, e.g. the DOCUMENT system variable);
// normalize to POSIX so File($path) resolves the same way on both inputs
If (Length($path)>0)
	If ($path[[1]]#"/")
		$path:=Convert path system to POSIX($path)
	End if
End if

For each ($e; $sel)
	$out+=Article_ReferenceText($e)+Char(13)
	$n+=1
End for each

$f:=File($path)
Folder($f.parent.path).create()
$f.create()
$f.setText($out)
Return $n
