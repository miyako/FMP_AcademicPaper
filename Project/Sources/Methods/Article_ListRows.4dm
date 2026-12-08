//%attributes = {"invisible":true}
// Builds the list-box rows: one object per article with the computed
// 書誌情報 (c書誌事項) and 著者 (c著者名) display lines.
#DECLARE($sel : 4D.EntitySelection) : Collection

var $rows : Collection
var $e : Object

$rows:=New collection()
For each ($e; $sel)
	$rows.push(New object("id"; $e.id; "biblio"; Article_BiblioText($e); "authors"; Article_AuthorsLine($e; False)))
End for each
Return $rows
