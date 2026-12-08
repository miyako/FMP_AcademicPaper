//%attributes = {"invisible":true}
// c所属付著者 equivalent: affiliation + name, or the bare name when no affiliation.
#DECLARE($author : Object) : Text

If (Length($author.affiliation)>0)
	Return $author.affiliation+" "+$author.name
End if
Return $author.name
