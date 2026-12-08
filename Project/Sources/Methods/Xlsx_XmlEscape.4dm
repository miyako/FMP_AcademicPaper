//%attributes = {"invisible":true}
// XML text escaping for the minimal xlsx writer.
#DECLARE($t : Text) : Text

$t:=Replace string($t; "&"; "&amp;")
$t:=Replace string($t; "<"; "&lt;")
$t:=Replace string($t; ">"; "&gt;")
$t:=Replace string($t; "\""; "&quot;")
Return $t
