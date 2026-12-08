//%attributes = {"invisible":true}
// メニューバー「設定 > システム設定」: edits the SystemDefaults title.
var $win : Integer
var $data : Object
var $def : Object

$def:=ds.SystemDefaults.all().first()
If ($def=Null)
	$data:=New object("systemTitle"; "論文管理")
Else
	$data:=New object("systemTitle"; $def.systemTitle)
End if
$win:=Open form window("SystemSettings"; Plain form window)
SET WINDOW RECT(420; 260; 820; 420)
DIALOG("SystemSettings"; $data)
CLOSE WINDOW($win)
If (OK=1)
	If ($def=Null)
		$def:=ds.SystemDefaults.new()
		$def.id:=Generate UUID()
	End if
	$def.systemTitle:=$data.systemTitle
	$def.updatedAt:=String(Current date; ISO date)+" "+String(Current time)
	$def.updatedBy:=Current user
	$def.save()
End if
