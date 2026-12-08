//%attributes = {"invisible":true}
If (FORM Event.code=On Clicked)
	var $win : Integer
	var $data : Object
	$data:=New object("title"; ""; "journal"; ""; "author"; ""; "year"; ""; "kind"; ""; "language"; "")
	$win:=Open form window("FindDialog"; Plain form window)
	SET WINDOW RECT(340; 200; 800; 590)
	DIALOG("FindDialog"; $data)
	CLOSE WINDOW($win)
	If (OK=1)
		Form.filter:="find"
		Form.findCriteria:=$data
		ArticleList_Refresh()
	End if
End if
