//%attributes = {"invisible":true}
// c論文タイプ / c言語タイプ equivalents ("論文"/"単行本", "和文"/"欧文").
#DECLARE($article : Object) : Text

If ($article.isBook)
	Return "単行本"
End if
Return "論文"
