//%attributes = {"invisible":true}
If (FORM Event.code=On Clicked)
	var $path : Text
	$path:=Select document(""; "xlsx"; "xlsx書出"; 0)  // options 0 = confirm before overwriting
	If (OK=1)
		If (Export_ArticlesXlsx(ArticleList_CurrentSelection(); $path))
			Form.status:="xlsx書出: "+$path
		End if
	End if
End if
