// SystemSettings form method.
Case of
	: (FORM Event.code=On Load)
		If (Not(Value type(Form.systemTitle)=Is text))
			Form.systemTitle:="論文管理"
		End if
End case
