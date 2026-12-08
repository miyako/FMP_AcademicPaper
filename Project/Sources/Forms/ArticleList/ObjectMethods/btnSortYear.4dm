//%attributes = {"invisible":true}
If (FORM Event.code=On Clicked)
	Form.sort:="year"
	ArticleList_Refresh()
End if
