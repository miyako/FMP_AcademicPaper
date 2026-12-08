//%attributes = {"invisible":true}
var $f : 4D.File
$f:=File("/PACKAGE/probe.txt")
$f.create()
$f.setText("probe ok: "+String(Current date; ISO date))
QUIT 4D
