//%attributes = {"invisible":true}
// メニューバー「設定 > このアプリについて」
var $win : Integer
$win:=Open form window("About"; Plain form window)
SET WINDOW RECT(430; 240; 870; 540)
DIALOG("About")
CLOSE WINDOW($win)
