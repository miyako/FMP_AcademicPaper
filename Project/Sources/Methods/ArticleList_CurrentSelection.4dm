//%attributes = {"invisible":true}
// The selection currently displayed by the ArticleList form (filter or find),
// in the current sort order. Must run inside the ArticleList form context.
#DECLARE : 4D.EntitySelection

var $sel : 4D.EntitySelection

If (Form.filter="find")
	$sel:=Article_Find(Form.findCriteria)
Else
	$sel:=Article_Select(Form.filter; "")
End if

Case of
	: (Form.sort="journal")
		$sel:=$sel.orderBy("journal asc, year asc")
	: (Form.sort="year")
		$sel:=$sel.orderBy("year asc, journal asc")
	Else
		$sel:=$sel.orderBy("seedSeq asc")
End case

Return $sel
