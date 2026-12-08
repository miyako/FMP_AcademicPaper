//%attributes = {"invisible":true}
If (FORM Event.code=On Clicked)
	Form.filter:="all"
	Form.findCriteria:=New object("title"; ""; "journal"; ""; "author"; ""; "year"; ""; "kind"; ""; "language"; "")
	ArticleList_Refresh()
End if
