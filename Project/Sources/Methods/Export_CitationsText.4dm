//%attributes = {"invisible":true}
// テキスト書出 equivalent: one 参考文献形式 citation per article, CR-separated,
// written as UTF-8. Returns the number of citations written.
#DECLARE($sel : 4D.EntitySelection; $path : Text) : Integer

var $e : Object
var $out : Text
var $f : 4D.File
var $n : Integer

For each ($e; $sel)
	$out+=Article_ReferenceText($e)+Char(13)
	$n+=1
End for each

$f:=File($path)
Folder($f.parent.path).create()
$f.create()
$f.setText($out)
Return $n
