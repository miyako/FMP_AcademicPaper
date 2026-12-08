//%attributes = {"invisible":true}
// c書誌事項 equivalent (FileMaker stored calculation, recomputed here from live fields).
// Formula reverse-engineered from the app0093 fmp2json dump (all 8 stored values reproduce exactly).
// Journal article: 題名 & 誌名 & " " & 年 & [", vol. "+巻] & [", no. "+号] & ", p. " & 開始 & ["-"+終了] & [" doi : "+DOI] & [" "+URL] & ". "
// Book (単行本):   題名 & 誌名/書名 & 発行所 & ", " & 年 & ", " & 総ページ数 & "p." & [", ISBN"+ISBN&"."] & " "
#DECLARE($article : Object) : Text

var $s : Text

If ($article.isBook)
	$s:=$article.title+$article.journal+$article.bookPublisher+", "+$article.year+", "+$article.bookPages+"p."
	If (Length($article.bookIsbn)>0)
		$s+=", ISBN"+$article.bookIsbn+"."
	End if
	$s+=" "
Else
	$s:=$article.title+$article.journal+" "+$article.year
	If (Length($article.volume)>0)
		$s:=$s+", vol. "+$article.volume
	End if
	If (Length($article.issue)>0)
		$s:=$s+", no. "+$article.issue
	End if
	$s:=$s+", p. "+$article.pageStart
	If (Length($article.pageEnd)>0)
		$s:=$s+"-"+$article.pageEnd
	End if
	If (Length($article.doi)>0)
		$s:=$s+" doi : "+$article.doi
	End if
	If (Length($article.url)>0)
		$s:=$s+" "+$article.url
	End if
	$s:=$s+". "
End if

Return $s
