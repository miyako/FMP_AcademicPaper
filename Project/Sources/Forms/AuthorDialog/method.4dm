// AuthorDialog form method: normalize the incoming data object.
Case of
	: (FORM Event.code=On Load)
		If (Not(Value type(Form.name)=Is text))
			Form.name:=""
		End if
		If (Not(Value type(Form.affiliation)=Is text))
			Form.affiliation:=""
		End if
		If (Not(Value type(Form.orderNo)=Is integer))
			Form.orderNo:=1
		End if
		If (Not(Value type(Form.isFirst)=Is boolean))
			Form.isFirst:=False
		End if
		If (Not(Value type(Form.note)=Is text))
			Form.note:=""
		End if
End case
