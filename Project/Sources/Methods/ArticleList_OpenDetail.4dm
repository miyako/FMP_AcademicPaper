//%attributes = {"invisible":true}
// Opens the ArticleDetail form for one article and refreshes the list on accept.
// The detail dialog is a modal because the caller must wait for the result
// (4dform "one modal window at a time": caller waits, child closes itself first).
#DECLARE($id : Text)

var $win : Integer
var $data : Object

$data:=New object("id"; $id)
$win:=Open form window("ArticleDetail"; Plain form window)
SET WINDOW RECT(180; 120; 940; 780)
DIALOG("ArticleDetail"; $data)
CLOSE WINDOW($win)
If (OK=1)
	ArticleList_Refresh()
End if
