//%attributes = {"invisible":true}
// 検索 (find) equivalent: builds the found selection from the FindDialog criteria.
// Criteria keys: title, journal, author, year, kind ("論文"/"単行本"/""), language ("和文"/"欧文"/"").
// Author search goes through the Authors table; the matched article ids are
// unioned with EntitySelection.add() (version-safe; no query "in" dependency).
#DECLARE($criteria : Object) : 4D.EntitySelection

var $sel : 4D.EntitySelection
var $part : 4D.EntitySelection

$sel:=ds.Articles.all()

If (Length($criteria.title)>0)
	$sel:=$sel.and(ds.Articles.query("title = :1"; "@"+$criteria.title+"@"))
End if

If (Length($criteria.journal)>0)
	$sel:=$sel.and(ds.Articles.query("journal = :1"; "@"+$criteria.journal+"@"))
End if

If (Length($criteria.year)>0)
	$sel:=$sel.and(ds.Articles.query("year = :1"; $criteria.year))
End if

If (Length($criteria.kind)>0)
	$sel:=$sel.and(ds.Articles.query("isBook = :1"; ($criteria.kind="単行本")))
End if

If (Length($criteria.language)>0)
	$sel:=$sel.and(ds.Articles.query("isForeign = :1"; ($criteria.language="欧文")))
End if

If (Length($criteria.author)>0)
	$part:=ds.Authors.query("name = :1"; "@"+$criteria.author+"@")
	If ($part.length>0)
		var $found : 4D.EntitySelection
		var $a : Object
		$found:=ds.Articles.newSelection()
		For each ($a; $part)
			$found.add(ds.Articles.get($a.articleId))
		End for each
		$part:=$found
	Else
		$part:=ds.Articles.newSelection()
	End if
	$sel:=$sel.and($part)
End if

Return $sel.orderBy("seedSeq asc")
