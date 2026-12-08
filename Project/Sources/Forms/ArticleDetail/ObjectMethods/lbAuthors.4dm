//%attributes = {"invisible":true}
Case of
	: (FORM Event.code=On Selection Change)
		// Form.selectedAuthor receives the clicked row via currentItemSource.
	: (FORM Event.code=On Double Clicked)
		ArticleDetail_EditSelAuthor
End case
