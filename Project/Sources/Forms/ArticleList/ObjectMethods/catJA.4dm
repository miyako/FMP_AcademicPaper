//%attributes = {"invisible":true}
If (FORM Event.code=On Clicked)
	Form.filter:="journalJA"
	ArticleList_Refresh()
End if
