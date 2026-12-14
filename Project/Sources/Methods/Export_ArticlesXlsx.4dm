//%attributes = {"invisible":true}
// xlsx書出 equivalent: writes the displayed selection to an .xlsx file
// (書誌 + 著者 columns). Returns True on success.
#DECLARE($sel : 4D.EntitySelection; $path : Text) : Boolean

var $headers : Collection
var $rows : Collection
var $e : Object
var $row : Collection

// $path may arrive POSIX ("/...", the default File()/Folder() expect) or as a
// system-style path (":" separators, e.g. the DOCUMENT system variable);
// normalize to POSIX so File($path) resolves the same way on both inputs
If (Length($path)>0)
	If ($path[[1]]#"/")
		$path:=Convert path system to POSIX($path)
	End if
End if

$headers:=New collection("誌名/書名"; "発行年"; "論文題名"; "種類"; "言語"; "巻"; "号"; "開始ページ"; "終了ページ"; "ISBN"; "発行所"; "総ページ数"; "DOI"; "URL"; "キーワード"; "書出用キーワード"; "著者")

$rows:=New collection()
For each ($e; $sel)
	$row:=New collection()
	$row.push($e.journal)
	$row.push($e.year)
	$row.push($e.title)
	$row.push(Article_TypeText($e))
	$row.push(Article_LanguageText($e))
	$row.push($e.volume)
	$row.push($e.issue)
	$row.push($e.pageStart)
	$row.push($e.pageEnd)
	$row.push($e.bookIsbn)
	$row.push($e.bookPublisher)
	$row.push($e.bookPages)
	$row.push($e.doi)
	$row.push($e.url)
	$row.push($e.keywords)
	$row.push(Article_KeywordsExport($e))
	$row.push(Article_AuthorsLine($e; True))
	$rows.push($row)
End for each

Return Xlsx_WriteSheet($headers; $rows; "論文"; $path)
