//%attributes = {"invisible":true}
If (FORM Event.code=On Clicked)
	Form.sort:="journal"
	ArticleList_Refresh()
End if
