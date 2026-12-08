//%attributes = {"invisible":true}
// Minimal OOXML spreadsheet writer (pure 4D): writes one sheet from a header
// collection and a collection of row collections (all values as inline strings)
// and zips the package with ZIP Create archive. The archive layout is verified
// with ZIP Read archive in Test_All.
#DECLARE($headers : Collection; $rows : Collection; $sheetName : Text; $path : Text) : Boolean

var $work : 4D.Folder
var $zip : 4D.File
var $part : 4D.File
var $xml : Text
var $i : Integer
var $st : Object

// /PACKAGE resolves to the project folder in tool4d and in full-4D runs alike
$work:=Folder("/PACKAGE/tmp_xlsx_"+Generate UUID()+"/")
$work.create()
$work.folder("_rels/").create()
$work.folder("xl/").create()
$work.folder("xl/_rels/").create()
$work.folder("xl/worksheets/").create()

// [Content_Types].xml
$xml:="<?xml version=\"1.0\" encoding=\"UTF-8\" standalone=\"yes\"?>"
$xml+="<Types xmlns=\"http://schemas.openxmlformats.org/package/2006/content-types\">"
$xml+="<Default Extension=\"rels\" ContentType=\"application/vnd.openxmlformats-package.relationships+xml\"/>"
$xml+="<Default Extension=\"xml\" ContentType=\"application/xml\"/>"
$xml+="<Override PartName=\"/xl/workbook.xml\" ContentType=\"application/vnd.openxmlformats-officedocument.spreadsheetml.sheet.main+xml\"/>"
$xml+="<Override PartName=\"/xl/worksheets/sheet1.xml\" ContentType=\"application/vnd.openxmlformats-officedocument.spreadsheetml.worksheet+xml\"/>"
$xml+="</Types>"
$part:=$work.file("[Content_Types].xml")
$part.create()
$part.setText($xml)

// _rels/.rels
$xml:="<?xml version=\"1.0\" encoding=\"UTF-8\" standalone=\"yes\"?>"
$xml+="<Relationships xmlns=\"http://schemas.openxmlformats.org/package/2006/relationships\">"
$xml+="<Relationship Id=\"rId1\" Type=\"http://schemas.openxmlformats.org/officeDocument/2006/relationships/officeDocument\" Target=\"xl/workbook.xml\"/>"
$xml+="</Relationships>"
$part:=$work.folder("_rels").file(".rels")
$part.create()
$part.setText($xml)

// xl/workbook.xml
$xml:="<?xml version=\"1.0\" encoding=\"UTF-8\" standalone=\"yes\"?>"
$xml+="<workbook xmlns=\"http://schemas.openxmlformats.org/spreadsheetml/2006/main\" xmlns:r=\"http://schemas.openxmlformats.org/officeDocument/2006/relationships\">"
$xml+="<sheets><sheet name=\""+Xlsx_XmlEscape($sheetName)+"\" sheetId=\"1\" r:id=\"rId1\"/></sheets>"
$xml+="</workbook>"
$part:=$work.folder("xl").file("workbook.xml")
$part.create()
$part.setText($xml)

// xl/_rels/workbook.xml.rels
$xml:="<?xml version=\"1.0\" encoding=\"UTF-8\" standalone=\"yes\"?>"
$xml+="<Relationships xmlns=\"http://schemas.openxmlformats.org/package/2006/relationships\">"
$xml+="<Relationship Id=\"rId1\" Type=\"http://schemas.openxmlformats.org/officeDocument/2006/relationships/worksheet\" Target=\"worksheets/sheet1.xml\"/>"
$xml+="</Relationships>"
$part:=$work.folder("xl").folder("_rels").file("workbook.xml.rels")
$part.create()
$part.setText($xml)

// xl/worksheets/sheet1.xml
$xml:="<?xml version=\"1.0\" encoding=\"UTF-8\" standalone=\"yes\"?>"
$xml+="<worksheet xmlns=\"http://schemas.openxmlformats.org/spreadsheetml/2006/main\"><sheetData>"
$xml+=Xlsx_RowXml($headers; 1)
For ($i; 0; $rows.length-1)
	$xml+=Xlsx_RowXml($rows[$i]; $i+2)
End for
$xml+="</sheetData></worksheet>"
$part:=$work.folder("xl").folder("worksheets").file("sheet1.xml")
$part.create()
$part.setText($xml)

$zip:=File($path)
Folder($zip.parent.path).create()
// origin first, destination second; ZIP Without enclosing folder puts the
// OOXML parts ([Content_Types].xml, _rels, xl/) at the archive root
$st:=ZIP Create archive($work; $zip; ZIP Without enclosing folder)
$work.delete(Delete with contents)

Return ($st.success=True)
