//%attributes = {"invisible":true}
// Rebuilds the author rows of the open ArticleDetail form.
// Must run inside the ArticleDetail form context. Rows carry the author id so
// edit/delete resolve the record by id (listbox.md pattern).
var $rows : Collection
var $a : Object

$rows:=New collection()
If (Length(Form.id)>0)
	For each ($a; Article_AuthorEntities(Form.entity))
		$rows.push(New object("id"; $a.id; "orderLabel"; Choose($a.orderNo>0; String($a.orderNo); ""); "display"; Author_DisplayName($a); "affiliation"; $a.affiliation; "name"; $a.name; "orderNo"; $a.orderNo; "isFirst"; $a.isFirst; "note"; $a.note))
	End for each
End if
Form.authorRows:=$rows
Form.selectedAuthor:=Null
