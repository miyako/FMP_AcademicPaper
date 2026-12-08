// On Startup database method.
// Opens the ArticleList form non-blocking (4dstartup pattern:
// Open form window + DIALOG(...; *)), never a blocking DIALOG here.
var $win : Integer
var $title : Text
var $def : Object

$def:=ds.SystemDefaults.all().first()
If ($def=Null)
	$def:=ds.SystemDefaults.new()
	$def.id:=Generate UUID()
	$def.systemTitle:="論文管理"
	$def.save()
End if
$title:=$def.systemTitle

If (ds.Articles.all().length=0)
	SeedData()
End if

$win:=Open form window("ArticleList"; Plain form window)
SET WINDOW TITLE($title; $win)
DIALOG("ArticleList"; {}; *)
