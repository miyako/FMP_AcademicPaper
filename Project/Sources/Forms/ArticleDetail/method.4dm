// ArticleDetail form method. Receives no parameters; Form.id selects the
// article ("" = new). The editable values live in the plain-object mirror
// Form.edit (input.md: entity attributes are non-assignable expressions and
// render empty when bound directly).
Case of
	: (FORM Event.code=On Load)
		var $e : Object
		If (Not(Value type(Form.id)=Is text))
			Form.id:=""
		End if
		If (Length(Form.id)>0)
			$e:=ds.Articles.get(Form.id)
		End if
		If ($e=Null)
			$e:=ds.Articles.new()
			Form.id:=""
		End if
		Form.entity:=$e
		Form.edit:=New object("title"; $e.title; "journal"; $e.journal; "volume"; $e.volume; "issue"; $e.issue; "pageStart"; $e.pageStart; "pageEnd"; $e.pageEnd; "year"; $e.year; "isBook"; $e.isBook; "isForeign"; $e.isForeign; "bookIsbn"; $e.bookIsbn; "bookPages"; $e.bookPages; "bookPublisher"; $e.bookPublisher; "keywords"; $e.keywords; "doi"; $e.doi; "url"; $e.url; "note"; $e.note)
		Form.edit.biblio:=Article_BiblioText($e)
		Form.authorRows:=New collection()
		Form.selectedAuthor:=Null
		ArticleDetail_LoadAuthors()
End case
