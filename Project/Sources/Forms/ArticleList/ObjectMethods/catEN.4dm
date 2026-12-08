//%attributes = {"invisible":true}
If (FORM Event.code=On Clicked)
	Form.filter:="journalEN"
	ArticleList_Refresh()
End if
