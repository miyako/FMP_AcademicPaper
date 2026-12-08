//%attributes = {"invisible":true}
If (FORM Event.code=On Clicked)
	Form.filter:="bookEN"
	ArticleList_Refresh()
End if
