//%attributes = {"invisible":true}
// Factory for the 4dcli dialog_screenshot_with_data chain: returns the form
// data object for a form name. Used to capture the ArticleDetail form at
// runtime with seeded data (first article, by FileMaker entry order).
#DECLARE($form : Object; $formName : Text) : Object

Case of
	: ($formName="ArticleDetail")
		Return New object("id"; ds.Articles.all().orderBy("seedSeq asc").first().id)
	: ($formName="AuthorDialog")
		Return New object("name"; "松原茂樹"; "affiliation"; "株式会社スプラッシュ"; "orderNo"; 2; "isFirst"; False; "note"; "")
	: ($formName="FindDialog")
		Return New object()
	: ($formName="SystemSettings")
		Return New object("systemTitle"; "論文管理")
	Else
		Return New object()
End case
