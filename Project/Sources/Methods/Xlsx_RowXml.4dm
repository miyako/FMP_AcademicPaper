//%attributes = {"invisible":true}
// One <row> of inline-string cells for Xlsx_WriteSheet.
#DECLARE($values : Collection; $rowNo : Integer) : Text

var $i : Integer
var $xml : Text

$xml:="<row r=\""+String($rowNo)+"\">"
For ($i; 0; $values.length-1)
	$xml+="<c t=\"inlineStr\"><is><t>"+Xlsx_XmlEscape(String($values[$i]))+"</t></is></c>"
End for
$xml+="</row>"
Return $xml
