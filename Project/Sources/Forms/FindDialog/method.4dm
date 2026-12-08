// FindDialog form method: initialize criteria fields and the object-based
// dropdowns (values/index/currentValue; index 0 = the blank "指定なし" entry).
Case of
	: (FORM Event.code=On Load)
		If (Not(Value type(Form.title)=Is text))
			Form.title:=""
		End if
		If (Not(Value type(Form.journal)=Is text))
			Form.journal:=""
		End if
		If (Not(Value type(Form.author)=Is text))
			Form.author:=""
		End if
		If (Not(Value type(Form.year)=Is text))
			Form.year:=""
		End if
		Form.dropKind:=New object("values"; New collection(""; "論文"; "単行本"); "index"; 0; "currentValue"; "")
		Form.dropLanguage:=New object("values"; New collection(""; "和文"; "欧文"); "index"; 0; "currentValue"; "")
End case
