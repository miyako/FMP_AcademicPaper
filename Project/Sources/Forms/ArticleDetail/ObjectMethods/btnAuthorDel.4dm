//%attributes = {"invisible":true}
If (FORM Event.code=On Clicked)
	If (Not(Value type(Form.selectedAuthor)=Is object))
		ALERT("著者を選択してください")
		Return
	End if
	// 21 R5: CONFIRM has no function result (syntaxEN.json, Compile project) — test OK instead
	CONFIRM("この著者を削除しますか？"; "削除"; "中止")
	If (OK=1)
		var $a : Object
		$a:=ds.Authors.get(Form.selectedAuthor.id)
		$a.drop()
		ArticleDetail_LoadAuthors()
	End if
End if
