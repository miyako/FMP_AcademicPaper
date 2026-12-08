//%attributes = {"invisible":true}
If (FORM Event.code=On Clicked)
	var $path : Text
	$path:=Select document(""; "txt"; "テキスト書出"; 0)  // options 0 = confirm before overwriting
	If (OK=1)
		Export_CitationsText(ArticleList_CurrentSelection(); $path)
		Form.status:="テキスト書出: "+$path
	End if
End if
