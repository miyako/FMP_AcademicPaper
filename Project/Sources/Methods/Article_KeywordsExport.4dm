//%attributes = {"invisible":true}
// c書出用キーワード equivalent: keyword lines joined with " | ".
// FileMaker stores the calculation value "abc | 抄録 | ..." for a source "abc\n抄録\n...".
#DECLARE($article : Object) : Text

var $t : Text
var $lines : Collection
var $i : Integer
var $out : Collection

$t:=Replace string($article.keywords; Char(13); Char(10))
$lines:=Split string($t; Char(10))
$out:=New collection()
For ($i; 0; $lines.length-1)
	If (Length($lines[$i])>0)
		$out.push($lines[$i])
	End if
End for
Return $out.join(" | ")
