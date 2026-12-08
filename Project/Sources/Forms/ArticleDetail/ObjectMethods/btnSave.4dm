//%attributes = {"invisible":true}
If (FORM Event.code=On Clicked)
	If (ArticleDetail_SaveEntity())
		ACCEPT
	End if
End if
