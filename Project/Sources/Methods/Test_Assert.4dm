//%attributes = {"invisible":true}
// Records one test result into the report object.
#DECLARE($report : Object; $name : Text; $ok : Boolean; $detail : Text)

$report.tests.push(New object("name"; $name; "ok"; $ok; "detail"; $detail))
If ($ok)
	$report.passed+=1
Else
	$report.failed+=1
End if
