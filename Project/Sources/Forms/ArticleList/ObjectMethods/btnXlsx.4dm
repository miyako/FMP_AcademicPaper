//%attributes = {"invisible":true}
If (FORM Event.code=On Clicked)
	// Select document returns only the file NAME; the full path arrives in
	// the DOCUMENT system variable. Without the File name entry option the
	// user can only pick an existing file, so pass it to allow saving a new one.
	var $name : Text
	$name:=Select document(""; "xlsx"; "xlsx書出"; File name entry)
	If (OK=1)
		If (Export_ArticlesXlsx(ArticleList_CurrentSelection(); Document))
			Form.status:="xlsx書出: "+Document
		End if
	End if
End if
