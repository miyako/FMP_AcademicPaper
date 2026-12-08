//%attributes = {"invisible":true}
// Copies the Form.edit mirror back onto the article entity and saves it.
// Creates the entity when the form was opened for a new article.
// Must run inside the ArticleDetail form context. Returns True on success.
#DECLARE : Boolean

var $e : Object
var $st : Object
var $now : Text

$now:=String(Current date; ISO date)+" "+String(Current time)

If (Length(Form.id)>0)
	$e:=ds.Articles.get(Form.id)
	If ($e=Null)
		Return False
	End if
Else
	$e:=ds.Articles.new()
	$e.id:=Generate UUID()
	$e.createdAt:=$now
	$e.createdBy:=Current user
End if

$e.title:=Form.edit.title
$e.journal:=Form.edit.journal
$e.volume:=Form.edit.volume
$e.issue:=Form.edit.issue
$e.pageStart:=Form.edit.pageStart
$e.pageEnd:=Form.edit.pageEnd
$e.year:=Form.edit.year
$e.isBook:=Form.edit.isBook
$e.isForeign:=Form.edit.isForeign
$e.bookIsbn:=Form.edit.bookIsbn
$e.bookPages:=Form.edit.bookPages
$e.bookPublisher:=Form.edit.bookPublisher
$e.keywords:=Form.edit.keywords
$e.doi:=Form.edit.doi
$e.url:=Form.edit.url
$e.note:=Form.edit.note
$e.updatedAt:=$now
$e.updatedBy:=Current user

$st:=$e.save()
If ($st.success)
	Form.id:=$e.id
	Form.entity:=$e
	Form.edit.biblio:=Article_BiblioText($e)
	Return True
End if
ALERT("保存に失敗しました: "+$st.statusText)
Return False
