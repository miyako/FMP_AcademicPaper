//%attributes = {"invisible":true}
// Returns the EntitySelection of Articles for a sidebar filter
// (FileMaker 種類: 全件 / 雑誌 和文 / 雑誌 欧文 / 単行本 和文 / 単行本 欧文)
// and a sort specification ("journal" | "year" | "" for FileMaker entry order).
#DECLARE($filter : Text; $sort : Text) : 4D.EntitySelection

var $sel : 4D.EntitySelection

Case of
	: ($filter="journalJA")
		$sel:=ds.Articles.query("isBook = :1 & isForeign = :2"; False; False)
	: ($filter="journalEN")
		$sel:=ds.Articles.query("isBook = :1 & isForeign = :2"; False; True)
	: ($filter="bookJA")
		$sel:=ds.Articles.query("isBook = :1 & isForeign = :2"; True; False)
	: ($filter="bookEN")
		$sel:=ds.Articles.query("isBook = :1 & isForeign = :2"; True; True)
	Else
		$sel:=ds.Articles.all()
End case

Case of
	: ($sort="journal")
		$sel:=$sel.orderBy("journal asc, year asc")
	: ($sort="year")
		$sel:=$sel.orderBy("year asc, journal asc")
	Else
		$sel:=$sel.orderBy("seedSeq asc")
End case

Return $sel
