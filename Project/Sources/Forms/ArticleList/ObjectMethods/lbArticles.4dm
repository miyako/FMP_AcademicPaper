//%attributes = {"invisible":true}
Case of
	: (FORM Event.code=On Selection Change)
		// Form.selected receives the clicked row via currentItemSource; the
		// double-click handler resolves the record by id (listbox.md pattern).
	: (FORM Event.code=On Double Clicked)
		If (Value type(Form.selected)=Is object)
			ArticleList_OpenDetail(Form.selected.id)
		End if
End case
