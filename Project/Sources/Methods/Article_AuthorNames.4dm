//%attributes = {"invisible":true}
// Returns the article's authors as a collection of display-name strings in
// FileMaker display order (see Article_AuthorEntities).
#DECLARE($article : Object) : Collection

var $entities : Collection
var $out : Collection
var $a : Object

$entities:=Article_AuthorEntities($article)
$out:=New collection()
For each ($a; $entities)
	$out.push(Author_DisplayName($a))
End for each
Return $out
