//%attributes = {"invisible":true}
// Headless test entry point: tool4d --startup-method Test_All.
// Verifies the ported calculation formulas against the FileMaker sample values,
// the ORDA queries behind the UI, and both exports. Writes a machine-readable
// report to /PACKAGE/test-report.json and quits (exit codes prove nothing under
// tool4d; the report file is the source of truth).
var $report : Object
var $ok : Boolean
var $sel : 4D.EntitySelection
var $e : Object
var $expected : Object
var $names : Collection
var $rows : Collection
var $detail : Text
var $n : Integer

ON ERR CALL("dump_on_err"; ek local)

$report:=New object("method"; "Test_All"; "tests"; New collection(); "passed"; 0; "failed"; 0)

// --- seed ---------------------------------------------------------------
LOG EVENT(Into system standard outputs; "t01 SeedData")
Test_Assert($report; "SeedData()"; SeedData(); "seed runs")
LOG EVENT(Into system standard outputs; "t02 counts")
Test_Assert($report; "counts: 8 articles / 23 authors"; (ds.Articles.all().length=8) & (ds.Authors.all().length=23); String(ds.Articles.all().length)+" / "+String(ds.Authors.all().length))
LOG EVENT(Into system standard outputs; "t03 sysdef")
Test_Assert($report; "SystemDefaults.title=論文管理"; ds.SystemDefaults.all().first().systemTitle="論文管理"; ds.SystemDefaults.all().first().systemTitle)

// --- foreign key integrity ---------------------------------------------
var $orphans : Integer
var $a : Object
LOG EVENT(Into system standard outputs; "t04 fk")
$orphans:=0
For each ($a; ds.Authors.all())
	If (ds.Articles.get($a.articleId)=Null)
		$orphans+=1
	End if
End for each
Test_Assert($report; "FK: every author resolves its article"; $orphans=0; String($orphans)+" orphans")

// --- calculations vs FileMaker values -----------------------------------
LOG EVENT(Into system standard outputs; "t05 expectations")
$expected:=New object()
Test_Expectations($expected)

LOG EVENT(Into system standard outputs; "t06 calc loop")
For each ($e; ds.Articles.all().orderBy("seedSeq asc"))
	$detail:="biblio "+$e.fmUUID
	$ok:=(Article_BiblioText($e)=$expected.biblio[$e.fmUUID])
	Test_Assert($report; $detail; $ok; Article_BiblioText($e)+" ~ "+$expected.biblio[$e.fmUUID])

	$detail:="authors "+$e.fmUUID
	$ok:=(Article_AuthorsLine($e; False)=$expected.authors[$e.fmUUID])
	Test_Assert($report; $detail; $ok; Article_AuthorsLine($e; False)+" ~ "+$expected.authors[$e.fmUUID])

	If ($expected.kw[$e.fmUUID]#Null)
		$detail:="keywords "+$e.fmUUID
		$ok:=(Article_KeywordsExport($e)=$expected.kw[$e.fmUUID])
		Test_Assert($report; $detail; $ok; Article_KeywordsExport($e)+" ~ "+$expected.kw[$e.fmUUID])
	End if
End for each

// --- author ordering rule (first author first, then 番号) ----------------
$e:=ds.Articles.query("fmUUID = :1"; "C3B0B1E6-7172-41E1-BCA9-7017637719BF").first()
$names:=Article_AuthorNames($e)
Test_Assert($report; "author order: first author heads the line"; $names[0]="やまださぶろう"; $names[0])
Test_Assert($report; "author order: 番号 asc afterwards"; $names[1]="やまだたろう"; $names[1])

// --- sidebar filters -----------------------------------------------------
Test_Assert($report; "filter journalJA=3"; Article_Select("journalJA"; "").length=3; String(Article_Select("journalJA"; "").length))
Test_Assert($report; "filter journalEN=2"; Article_Select("journalEN"; "").length=2; String(Article_Select("journalEN"; "").length))
Test_Assert($report; "filter bookJA=2"; Article_Select("bookJA"; "").length=2; String(Article_Select("bookJA"; "").length))
Test_Assert($report; "filter bookEN=1"; Article_Select("bookEN"; "").length=1; String(Article_Select("bookEN"; "").length))
Test_Assert($report; "filter all=8"; Article_Select("all"; "").length=8; String(Article_Select("all"; "").length))

// --- sorts ---------------------------------------------------------------
$sel:=Article_Select("all"; "year")
Test_Assert($report; "sort by year: 2002 first"; $sel.first().year="2002"; $sel.first().year)
$sel:=Article_Select("all"; "journal")
Test_Assert($report; "sort by journal: 8 rows"; $sel.length=8; String($sel.length))

// --- find ----------------------------------------------------------------
var $crit : Object
$crit:=New object("title"; ""; "journal"; ""; "author"; ""; "year"; ""; "kind"; ""; "language"; "")
$crit.author:="松原"
Test_Assert($report; "find author=松原 → 2"; Article_Find($crit).length=2; String(Article_Find($crit).length))
$crit:=New object("title"; "ESCORT"; "journal"; ""; "author"; ""; "year"; ""; "kind"; ""; "language"; "")
Test_Assert($report; "find title contains ESCORT → 2"; Article_Find($crit).length=2; String(Article_Find($crit).length))
$crit:=New object("title"; ""; "journal"; ""; "author"; ""; "year"; "2008"; "kind"; ""; "language"; "")
Test_Assert($report; "find year=2008 → 4"; Article_Find($crit).length=4; String(Article_Find($crit).length))
$crit:=New object("title"; ""; "journal"; ""; "author"; ""; "year"; ""; "kind"; "単行本"; "language"; "")
Test_Assert($report; "find kind=単行本 → 3"; Article_Find($crit).length=3; String(Article_Find($crit).length))
$crit:=New object("title"; ""; "journal"; ""; "author"; ""; "year"; ""; "kind"; ""; "language"; "欧文")
Test_Assert($report; "find language=欧文 → 3"; Article_Find($crit).length=3; String(Article_Find($crit).length))

// --- list rows -----------------------------------------------------------
$rows:=Article_ListRows(Article_Select("all"; ""))
Test_Assert($report; "list rows: 8 with computed lines"; ($rows.length=8) & (Length($rows[0].biblio)>0) & (Length($rows[0].authors)>0); String($rows.length)+" rows; row0="+$rows[0].biblio)

// --- text export ---------------------------------------------------------
$n:=Export_CitationsText(Article_Select("all"; ""); "/PACKAGE/out/test-citations.txt")
$detail:=File("/PACKAGE/out/test-citations.txt").getText()
Test_Assert($report; "text export: 8 citations"; $n=8; String($n))
$ok:=True
For each ($e; ds.Articles.all())
	If (Position(Article_ReferenceText($e); $detail)=0)
		$ok:=False
	End if
End for each
Test_Assert($report; "text export: content round-trips"; $ok; "")

// --- xlsx export ---------------------------------------------------------
$ok:=Export_ArticlesXlsx(Article_Select("all"; ""); "/PACKAGE/out/test-articles.xlsx")
Test_Assert($report; "xlsx export: archive built"; $ok; "")

var $zip : Object
$zip:=ZIP Read archive(File("/PACKAGE/out/test-articles.xlsx"))
Test_Assert($report; "xlsx: [Content_Types].xml at archive root"; $zip.root.file("[Content_Types].xml").exists; "root folders: "+String($zip.root.folders.length))
Test_Assert($report; "xlsx: xl/workbook.xml present"; $zip.root.folder("xl").file("workbook.xml").exists; "")
Test_Assert($report; "xlsx: xl/worksheets/sheet1.xml present"; $zip.root.folder("xl").folder("worksheets").file("sheet1.xml").exists; "")

// --- report --------------------------------------------------------------
$report.finished:=Timestamp
Folder("/PACKAGE/out/").create()
File("/PACKAGE/test-report.json").create()
File("/PACKAGE/test-report.json").setText(JSON Stringify($report; *))
QUIT 4D
