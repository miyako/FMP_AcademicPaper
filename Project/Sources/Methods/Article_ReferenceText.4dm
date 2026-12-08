//%attributes = {"invisible":true}
// c参考文献書出用 equivalent: the reference-style citation used by the テキスト書出
// export. Unstored in FileMaker (not recoverable from the dump); defined here as
// the full author line followed by the bibliographic line.
#DECLARE($article : Object) : Text

Return Article_AuthorsLine($article; True)+" "+Article_BiblioText($article)
