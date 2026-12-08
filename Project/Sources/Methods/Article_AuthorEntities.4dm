//%attributes = {"invisible":true}
// Returns the article's authors as a collection of author entities in
// FileMaker display order: the 第一著者 (first author) first, then the rest by
// 番号 (orderNo, 0 = unspecified, last), ties broken by FileMaker entry order (seedSeq).
#DECLARE($article : Object) : Collection

var $sel : 4D.EntitySelection
var $c : Collection
var $a : Object

$sel:=ds.Authors.query("articleId = :1"; $article.id)
If ($sel.length=0)
	Return New collection()
End if

// flatten to objects and build one numeric sort key: isFirst first, then
// orderNo (0 = unspecified, last), ties broken by FileMaker entry order.
// Collection.orderBy() rejects boolean criteria ("isFirst desc" -> [45]
// Field or variable expected), so the key must be numeric.
$c:=New collection()
For each ($a; $sel)
	$c.push(New object("entity"; $a; "name"; Author_DisplayName($a); "key"; (Choose($a.isFirst; 0; 1)*1000000)+(Choose($a.orderNo>0; $a.orderNo; 9999)*100)+$a.seedSeq))
End for each

// orderBy() RETURNS a new sorted collection; it does not sort in place
$c:=$c.orderBy("key asc")

// unwrap back to the entities in sorted order
var $out : Collection
var $i : Integer
$out:=New collection()
For ($i; 0; $c.length-1)
	$out.push($c[$i].entity)
End for
Return $out
