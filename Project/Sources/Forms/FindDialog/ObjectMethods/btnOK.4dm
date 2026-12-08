//%attributes = {"invisible":true}
If (FORM Event.code=On Clicked)
	// flatten the dropdown selections into the criteria the caller reads back
	Form.kind:=Form.dropKind.currentValue
	Form.language:=Form.dropLanguage.currentValue
	ACCEPT
End if
