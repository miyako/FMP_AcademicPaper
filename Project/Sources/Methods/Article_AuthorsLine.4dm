//%attributes = {"invisible":true}
// c著者名 / c書出用著者名 equivalents, reverse-engineered from screenshot 2 of app0093
// (pixel-verified separators) and the shipped sample data:
//   和文: every displayed author followed by "、", then "ほか" when more than 3 remain
//   欧文: authors joined with "；", then " et al." when more than 3
// The display variant (c著者名) shows at most 3 names; the export variant (c書出用著者名,
// $export=True) lists all of them.
#DECLARE($article : Object; $export : Boolean) : Text

var $names : Collection
var $c : Collection
var $i : Integer
var $s : Text
var $limit : Integer
var $more : Boolean

$names:=Article_AuthorNames($article)
If ($names.length=0)
	Return ""
End if

$limit:=$names.length
$more:=False
If (Not($export) & ($names.length>3))
	$limit:=3
	$more:=True
End if

$s:=""
If ($article.isForeign)
	$c:=New collection()
	For ($i; 0; $limit-1)
		$c.push($names[$i])
	End for
	$s:=$c.join("；")
	If ($more)
		$s:=$s+" et al."
	End if
Else
	For ($i; 0; $limit-1)
		$s:=$s+$names[$i]+"、"
	End for
	If ($more)
		$s:=$s+"ほか"
	End if
End if

Return $s
