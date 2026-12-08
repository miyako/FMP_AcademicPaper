//%attributes = {"invisible":true}
If (FORM Event.code=On Clicked)
	// a new article must exist before authors can attach: save silently first
	If (Length(Form.id)=0)
		If (Not(ArticleDetail_SaveEntity()))
			Return
		End if
	End if
	var $win : Integer
	var $data : Object
	var $st : Object
	$data:=New object("name"; ""; "affiliation"; ""; "orderNo"; Form.authorRows.length+1; "isFirst"; (Form.authorRows.length=0); "note"; "")
	$win:=Open form window("AuthorDialog"; Plain form window)
	SET WINDOW RECT(380; 220; 780; 500)
	DIALOG("AuthorDialog"; $data)
	CLOSE WINDOW($win)
	If (OK=1)
		var $a : Object
		$a:=ds.Authors.new()
		$a.id:=Generate UUID()
		$a.articleId:=Form.id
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
End if
