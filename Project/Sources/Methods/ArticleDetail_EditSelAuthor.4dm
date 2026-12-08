//%attributes = {"invisible":true}
// Opens the AuthorDialog for the author row currently selected in the
// ArticleDetail form and applies the result. Must run in the form context.
If (Not(Value type(Form.selectedAuthor)=Is object))
	ALERT("著者を選択してください")
	Return
End if
var $win : Integer
var $data : Object
var $st : Object
var $a : Object
$a:=ds.Authors.get(Form.selectedAuthor.id)
$data:=New object("name"; $a.name; "affiliation"; $a.affiliation; "orderNo"; $a.orderNo; "isFirst"; $a.isFirst; "note"; $a.note)
$win:=Open form window("AuthorDialog"; Plain form window)
SET WINDOW RECT(380; 220; 780; 500)
DIALOG("AuthorDialog"; $data)
CLOSE WINDOW($win)
If (OK=1)
	$a.name:=$data.name
	$a.affiliation:=$data.affiliation
	$a.orderNo:=$data.orderNo
	$a.isFirst:=$data.isFirst
	$a.note:=$data.note
	$st:=$a.save()
	If ($st.success)
		ArticleDetail_LoadAuthors()
	Else
		ALERT("保存に失敗しました: "+$st.statusText)
	End if
End if
