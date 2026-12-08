//%attributes = {"invisible":true}
// Rebuilds Form.rows and Form.status for the ArticleList form.
// Must run inside the ArticleList form context (called from its form/object
// methods, same process). Mirrors FileMaker's found-set behaviour: the 種類
// sidebar filter or the 検索 criteria select the records, the 誌名/発行年
// buttons sort them, and the status line is the s集計件数 equivalent.
var $sel : 4D.EntitySelection

If (Not(Value type(Form.filter)=Is text))
	Form.filter:="all"
End if
If (Not(Value type(Form.sort)=Is text))
	Form.sort:=""
End if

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

Form.rows:=Article_ListRows($sel)
Form.status:="表示中"+String($sel.length)+"件／全"+String(ds.Articles.all().length)+"件"
