//%attributes = {"invisible":true}
If (FORM Event.code=On Clicked)
	// Select document returns only the file NAME; the full path arrives in
	// the DOCUMENT system variable. Without the File name entry option the
	// user can only pick an existing file, so pass it to allow saving a new one.
	var $name : Text
	$name:=Select document(""; "xlsx"; "xlsx書出"; File name entry)
	If (OK=1)
		// DOCUMENT is a system-style path (":" separators); the export API and
		// File() default to POSIX, so convert before handing it on
		var $posix : Text
		$posix:=Convert path system to POSIX(Document)
		If (Export_ArticlesXlsx(ArticleList_CurrentSelection(); $posix))
			Form.status:="xlsx書出: "+$posix
		End if
	End if
End if
