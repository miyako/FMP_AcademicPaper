//%attributes = {"invisible":true}
// ArticleList form method: initializes the list state on load.
// Receives no parameters; state arrives via Form (DIALOG second argument).
Case of
	: (FORM Event.code=On Load)
		If (Not(Value type(Form.findCriteria)=Is object))
			Form.findCriteria:=New object("title"; ""; "journal"; ""; "author"; ""; "year"; ""; "kind"; ""; "language"; "")
		End if
		ArticleList_Refresh()
End case
