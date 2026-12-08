//%attributes = {"invisible":true}
// c言語タイプ equivalent: "和文" (Japanese) / "欧文" (Western).
#DECLARE($article : Object) : Text

If ($article.isForeign)
	Return "欧文"
End if
Return "和文"
