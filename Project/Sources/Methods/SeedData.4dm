//%attributes = {"invisible":true}
// Seeds Articles / Authors / SystemDefaults from the FileMaker sample app0093 (論文管理).
// Generated from tools/4dfmp12/fmp2json dump; FileMaker PUA characters (U+E000-U+F8FF) stripped.
// Values are verbatim (including trailing periods the original calc formulas rely on).
#DECLARE : Boolean

var $ok : Boolean
If (ds.Articles.all().length>0)
	$ok:=True  // already seeded
	Return $ok
End if
var $e : Object
var $now : Text
$now:=String(Current date; ISO date)+" "+String(Current time)
$e:=ds.SystemDefaults.new()
	$e.id:=Generate UUID()
	$e.systemTitle:="論文管理"
	$e.updatedAt:=$now
	$e.updatedBy:="seed"
	$e.save()
$e:=ds.Articles.new()
	$e.id:=Generate UUID()
	$e.fmUUID:="C26F029C-E2D1-4560-86F4-F2A083BED903"
	$e.title:="英文作成支援ツールとしての用例 文検索システムESCORT."
	$e.journal:="情報管理."
	$e.year:="2008"
	$e.keywords:="abc"+Char(10)+"抄録"+Char(10)+"キーワード"+Char(10)+"ソート"+Char(10)+"検索"
	$e.createdAt:="2021/08/03 10:10:16"
	$e.createdBy:="splash"
	$e.updatedAt:="2021/08/10 12:04:47"
	$e.updatedBy:="splash"
	$e.isBook:=("0"="1")
	$e.isForeign:=("0"="1")
	$e.seedSeq:=1
	$e.save()
$e:=ds.Articles.new()
	$e.id:=Generate UUID()
	$e.fmUUID:="0C15B729-5BCA-4951-8F73-1A8CFA5B4D80"
	$e.title:="特集,東アジア環境共生系:黄砂は何を運んでくるのか."
	$e.journal:="科学."
	$e.volume:="78"
	$e.issue:="7"
	$e.pageStart:="729"
	$e.pageEnd:="735"
	$e.year:="2008"
	$e.createdAt:="2021/08/04 11:29:34"
	$e.createdBy:="splash"
	$e.updatedAt:="2021/08/04 16:41:07"
	$e.updatedBy:="splash"
	$e.isBook:=("0"="1")
	$e.isForeign:=("0"="1")
	$e.seedSeq:=1
	$e.save()
$e:=ds.Articles.new()
	$e.id:=Generate UUID()
	$e.fmUUID:="66B96630-7FB8-49F9-B416-16AA498B386C"
	$e.title:="Struc- ture of the Ebola virus glycoprotein bound to an antibody from a human survivor."
	$e.journal:="Nature."
	$e.volume:="454"
	$e.issue:="7201"
	$e.pageStart:="177"
	$e.pageEnd:="182"
	$e.year:="2008"
	$e.createdAt:="2021/08/04 11:30:30"
	$e.createdBy:="splash"
	$e.updatedAt:="2021/08/04 16:41:13"
	$e.updatedBy:="splash"
	$e.isBook:=("0"="1")
	$e.isForeign:=("1"="1")
	$e.seedSeq:=1
	$e.save()
$e:=ds.Articles.new()
	$e.id:=Generate UUID()
	$e.fmUUID:="C3B0B1E6-7172-41E1-BCA9-7017637719BF"
	$e.title:="英文作成支援ツールとしての用例 文検索システムESCORT."
	$e.journal:="情報管理."
	$e.issue:="4"
	$e.pageStart:="12"
	$e.year:="2008"
	$e.doi:="10.1241/johokanri.51.251."
	$e.url:="http://joi.jlc.jst.go.jp/JST. JSTAGE/johokanri/51.251"
	$e.createdAt:="2021/08/04 15:50:25"
	$e.createdBy:="splash"
	$e.updatedAt:="2021/08/05 11:49:29"
	$e.updatedBy:="splash"
	$e.isBook:=("0"="1")
	$e.isForeign:=("0"="1")
	$e.seedSeq:=1
	$e.save()
$e:=ds.Articles.new()
	$e.id:=Generate UUID()
	$e.fmUUID:="FE42BCEC-3310-4D98-A4E6-D70030FA413D"
	$e.title:="Differential recruitment of pre-mRNA splicing factors to alternatively spliced transcripts in vivo."
	$e.journal:="PLoSBiol."
	$e.volume:="3"
	$e.issue:="11"
	$e.year:="2005"
	$e.doi:="10.1371/journal.pbio.0030374."
	$e.url:="http://biology.plosjournals.org/perlserv/?request=get-document &doi=10.1371/journal.pbio.0030374"
	$e.createdAt:="2021/08/04 16:39:47"
	$e.createdBy:="splash"
	$e.updatedAt:="2021/08/04 16:42:38"
	$e.updatedBy:="splash"
	$e.isBook:=("0"="1")
	$e.isForeign:=("1"="1")
	$e.seedSeq:=1
	$e.save()
$e:=ds.Articles.new()
	$e.id:=Generate UUID()
	$e.fmUUID:="1BFA2D22-0882-414C-9F8F-8DA84AF12D1E"
	$e.journal:="グローバルスタンダードと国家戦略."
	$e.year:="2005"
	$e.bookIsbn:="4-7571-4100-9"
	$e.bookPages:="272"
	$e.bookPublisher:="NTT出版"
	$e.createdAt:="2021/08/04 16:43:33"
	$e.createdBy:="splash"
	$e.updatedAt:="2021/08/04 16:44:37"
	$e.updatedBy:="splash"
	$e.isBook:=("1"="1")
	$e.isForeign:=("0"="1")
	$e.seedSeq:=1
	$e.save()
$e:=ds.Articles.new()
	$e.id:=Generate UUID()
	$e.fmUUID:="50ED3B5B-A744-4CC3-8DEE-5223802AC9CD"
	$e.journal:="Understanding Molecular Simulation: From Algorithms to Applications. 2nd ed.."
	$e.year:="2002"
	$e.bookPages:="664"
	$e.bookPublisher:="Academic Press"
	$e.createdAt:="2021/08/04 16:44:48"
	$e.createdBy:="splash"
	$e.updatedAt:="2021/08/04 16:45:44"
	$e.updatedBy:="splash"
	$e.isBook:=("1"="1")
	$e.isForeign:=("0"="1")
	$e.seedSeq:=1
	$e.save()
$e:=ds.Articles.new()
	$e.id:=Generate UUID()
	$e.fmUUID:="A6F22A6C-5DAD-4C79-B594-DD4EBD41586B"
	$e.title:="論文の題名論文の題名論文の題名論文の題名論文の題名論文の題名"
	$e.journal:="雑誌名雑誌名雑誌名雑誌名雑誌名雑誌名雑誌名雑誌名."
	$e.year:="2021"
	$e.keywords:="あああ"+Char(10)+"ううう"+Char(10)+"おおお"+Char(10)+"あうお"+Char(10)+"ききき"
	$e.createdAt:="2021/08/10 10:12:14"
	$e.createdBy:="splash"
	$e.updatedAt:="2021/08/25 10:12:47"
	$e.updatedBy:="splash"
	$e.isBook:=("1"="1")
	$e.isForeign:=("1"="1")
	$e.seedSeq:=1
	$e.save()
$e:=ds.Authors.new()
	$e.id:=Generate UUID()
	$e.fmUUID:="C5DF4A17-DC83-48B2-ABBC-32D7E3189D71"
	$e.name:="岩坂泰信"
	$e.createdAt:="2021/08/04 14:20:31"
	$e.createdBy:="splash"
	$e.updatedAt:="2021/08/04 15:23:58"
	$e.updatedBy:="splash"
	$e.orderNo:=0
	$e.isFirst:=("0"="1")
	$e.articleId:=ds.Articles.query("fmUUID = :1"; "0C15B729-5BCA-4951-8F73-1A8CFA5B4D80").first().id
	$e.seedSeq:=1
	$e.save()
$e:=ds.Authors.new()
	$e.id:=Generate UUID()
	$e.fmUUID:="56641875-025C-4D65-ADE4-75F26E9C3603"
	$e.name:="Lee, Jeffrey E."
	$e.createdAt:="2021/08/04 14:29:08"
	$e.createdBy:="splash"
	$e.updatedAt:="2021/08/04 15:48:48"
	$e.updatedBy:="splash"
	$e.orderNo:=0
	$e.isFirst:=("1"="1")
	$e.articleId:=ds.Articles.query("fmUUID = :1"; "66B96630-7FB8-49F9-B416-16AA498B386C").first().id
	$e.seedSeq:=1
	$e.save()
$e:=ds.Authors.new()
	$e.id:=Generate UUID()
	$e.fmUUID:="F5656985-D64F-48F3-8A59-3A07735ED09A"
	$e.name:="Fusco, Marnie L."
	$e.createdAt:="2021/08/04 14:29:35"
	$e.createdBy:="splash"
	$e.updatedAt:="2021/08/04 15:46:53"
	$e.updatedBy:="splash"
	$e.orderNo:=0
	$e.isFirst:=("0"="1")
	$e.articleId:=ds.Articles.query("fmUUID = :1"; "66B96630-7FB8-49F9-B416-16AA498B386C").first().id
	$e.seedSeq:=1
	$e.save()
$e:=ds.Authors.new()
	$e.id:=Generate UUID()
	$e.fmUUID:="7B7AED92-8E15-47AE-8723-9859D90A775E"
	$e.name:="Hessell, Ann J."
	$e.createdAt:="2021/08/04 14:29:51"
	$e.createdBy:="splash"
	$e.updatedAt:="2021/08/04 15:46:53"
	$e.updatedBy:="splash"
	$e.orderNo:=0
	$e.isFirst:=("0"="1")
	$e.articleId:=ds.Articles.query("fmUUID = :1"; "66B96630-7FB8-49F9-B416-16AA498B386C").first().id
	$e.seedSeq:=1
	$e.save()
$e:=ds.Authors.new()
	$e.id:=Generate UUID()
	$e.fmUUID:="C0491763-C77A-44C8-8678-DAED09B4A0F4"
	$e.name:="松原茂樹"
	$e.createdAt:="2021/08/04 15:22:01"
	$e.createdBy:="splash"
	$e.updatedAt:="2021/08/04 15:23:27"
	$e.updatedBy:="splash"
	$e.orderNo:=0
	$e.isFirst:=("1"="1")
	$e.articleId:=ds.Articles.query("fmUUID = :1"; "C26F029C-E2D1-4560-86F4-F2A083BED903").first().id
	$e.seedSeq:=1
	$e.save()
$e:=ds.Authors.new()
	$e.id:=Generate UUID()
	$e.fmUUID:="FE4A63E0-2D1C-4546-A5E3-BBF094760046"
	$e.name:="加藤芳秀"
	$e.createdAt:="2021/08/04 15:22:08"
	$e.createdBy:="splash"
	$e.updatedAt:="2021/08/04 15:23:26"
	$e.updatedBy:="splash"
	$e.orderNo:=0
	$e.isFirst:=("0"="1")
	$e.articleId:=ds.Articles.query("fmUUID = :1"; "C26F029C-E2D1-4560-86F4-F2A083BED903").first().id
	$e.seedSeq:=1
	$e.save()
$e:=ds.Authors.new()
	$e.id:=Generate UUID()
	$e.fmUUID:="DC4EA7A9-7EB7-414C-8DC2-8318B926B90B"
	$e.name:="江川誠二"
	$e.createdAt:="2021/08/04 15:22:23"
	$e.createdBy:="splash"
	$e.updatedAt:="2021/08/04 15:22:25"
	$e.updatedBy:="splash"
	$e.orderNo:=0
	$e.isFirst:=("0"="1")
	$e.articleId:=ds.Articles.query("fmUUID = :1"; "C26F029C-E2D1-4560-86F4-F2A083BED903").first().id
	$e.seedSeq:=1
	$e.save()
$e:=ds.Authors.new()
	$e.id:=Generate UUID()
	$e.fmUUID:="956E773D-C62D-4120-A308-442AC96DF75A"
	$e.name:="aaaa, bbbb."
	$e.createdAt:="2021/08/04 15:49:02"
	$e.createdBy:="splash"
	$e.updatedAt:="2021/08/04 15:49:13"
	$e.updatedBy:="splash"
	$e.orderNo:=0
	$e.isFirst:=("0"="1")
	$e.articleId:=ds.Articles.query("fmUUID = :1"; "66B96630-7FB8-49F9-B416-16AA498B386C").first().id
	$e.seedSeq:=1
	$e.save()
$e:=ds.Authors.new()
	$e.id:=Generate UUID()
	$e.fmUUID:="7068F530-B018-4997-9C0F-46A86344D432"
	$e.name:="松原茂樹"
	$e.createdAt:="2021/08/04 15:51:15"
	$e.createdBy:="splash"
	$e.updatedAt:="2021/08/05 8:55:50"
	$e.updatedBy:="splash"
	$e.orderNo:=2
	$e.isFirst:=("0"="1")
	$e.articleId:=ds.Articles.query("fmUUID = :1"; "C3B0B1E6-7172-41E1-BCA9-7017637719BF").first().id
	$e.seedSeq:=1
	$e.save()
$e:=ds.Authors.new()
	$e.id:=Generate UUID()
	$e.fmUUID:="06DA2C1D-5558-4674-ABCA-944D77064A0C"
	$e.name:="Mabon, S. A."
	$e.createdAt:="2021/08/04 16:42:52"
	$e.createdBy:="splash"
	$e.updatedAt:="2021/08/04 16:43:02"
	$e.updatedBy:="splash"
	$e.orderNo:=0
	$e.isFirst:=("0"="1")
	$e.articleId:=ds.Articles.query("fmUUID = :1"; "FE42BCEC-3310-4D98-A4E6-D70030FA413D").first().id
	$e.seedSeq:=1
	$e.save()
$e:=ds.Authors.new()
	$e.id:=Generate UUID()
	$e.fmUUID:="CE809DA9-750B-4C61-AB6C-78C5B1D073BB"
	$e.name:="Misteli, T."
	$e.createdAt:="2021/08/04 16:43:02"
	$e.createdBy:="splash"
	$e.updatedAt:="2021/08/04 16:43:04"
	$e.updatedBy:="splash"
	$e.orderNo:=0
	$e.isFirst:=("0"="1")
	$e.articleId:=ds.Articles.query("fmUUID = :1"; "FE42BCEC-3310-4D98-A4E6-D70030FA413D").first().id
	$e.seedSeq:=1
	$e.save()
$e:=ds.Authors.new()
	$e.id:=Generate UUID()
	$e.fmUUID:="39D78E4B-01AA-433B-A26E-7E0FD44B99C8"
	$e.name:="坂村健"
	$e.createdAt:="2021/08/04 16:43:50"
	$e.createdBy:="splash"
	$e.updatedAt:="2021/08/04 16:43:54"
	$e.updatedBy:="splash"
	$e.orderNo:=0
	$e.isFirst:=("0"="1")
	$e.articleId:=ds.Articles.query("fmUUID = :1"; "1BFA2D22-0882-414C-9F8F-8DA84AF12D1E").first().id
	$e.seedSeq:=1
	$e.save()
$e:=ds.Authors.new()
	$e.id:=Generate UUID()
	$e.fmUUID:="799B9369-4E97-45B8-BCD4-A0A527776BCA"
	$e.name:="Frenkel, D."
	$e.createdAt:="2021/08/04 16:45:09"
	$e.createdBy:="splash"
	$e.updatedAt:="2021/08/04 16:45:12"
	$e.updatedBy:="splash"
	$e.orderNo:=0
	$e.isFirst:=("0"="1")
	$e.articleId:=ds.Articles.query("fmUUID = :1"; "50ED3B5B-A744-4CC3-8DEE-5223802AC9CD").first().id
	$e.seedSeq:=1
	$e.save()
$e:=ds.Authors.new()
	$e.id:=Generate UUID()
	$e.fmUUID:="A49849E3-67ED-4DCF-ACBD-65412F8352E3"
	$e.name:="Smit, B."
	$e.createdAt:="2021/08/04 16:45:16"
	$e.createdBy:="splash"
	$e.updatedAt:="2021/08/04 16:45:19"
	$e.updatedBy:="splash"
	$e.orderNo:=0
	$e.isFirst:=("0"="1")
	$e.articleId:=ds.Articles.query("fmUUID = :1"; "50ED3B5B-A744-4CC3-8DEE-5223802AC9CD").first().id
	$e.seedSeq:=1
	$e.save()
$e:=ds.Authors.new()
	$e.id:=Generate UUID()
	$e.fmUUID:="8A9B7DD4-8C9D-499F-90E4-AF3D5BF71D5D"
	$e.name:="やまだたろう"
	$e.createdAt:="2021/08/05 8:54:59"
	$e.createdBy:="splash"
	$e.updatedAt:="2021/08/05 8:55:50"
	$e.updatedBy:="splash"
	$e.orderNo:=1
	$e.isFirst:=("0"="1")
	$e.articleId:=ds.Articles.query("fmUUID = :1"; "C3B0B1E6-7172-41E1-BCA9-7017637719BF").first().id
	$e.seedSeq:=1
	$e.save()
$e:=ds.Authors.new()
	$e.id:=Generate UUID()
	$e.fmUUID:="3165C94A-E8EF-4F29-BB84-F4BBEFB6AE9F"
	$e.name:="やまだじろう"
	$e.createdAt:="2021/08/05 8:55:13"
	$e.createdBy:="splash"
	$e.updatedAt:="2021/08/05 8:55:50"
	$e.updatedBy:="splash"
	$e.orderNo:=3
	$e.isFirst:=("0"="1")
	$e.articleId:=ds.Articles.query("fmUUID = :1"; "C3B0B1E6-7172-41E1-BCA9-7017637719BF").first().id
	$e.seedSeq:=1
	$e.save()
$e:=ds.Authors.new()
	$e.id:=Generate UUID()
	$e.fmUUID:="683969D0-74DA-465F-B154-BE9D338F502D"
	$e.name:="やまださぶろう"
	$e.createdAt:="2021/08/05 8:55:21"
	$e.createdBy:="splash"
	$e.updatedAt:="2021/08/05 8:55:50"
	$e.updatedBy:="splash"
	$e.orderNo:=4
	$e.isFirst:=("1"="1")
	$e.articleId:=ds.Articles.query("fmUUID = :1"; "C3B0B1E6-7172-41E1-BCA9-7017637719BF").first().id
	$e.seedSeq:=1
	$e.save()
$e:=ds.Authors.new()
	$e.id:=Generate UUID()
	$e.fmUUID:="33F86507-FDEE-41A6-9682-D2081F418299"
	$e.name:="aaaaa."
	$e.createdAt:="2021/08/05 8:56:11"
	$e.createdBy:="splash"
	$e.updatedAt:="2021/08/05 8:56:47"
	$e.updatedBy:="splash"
	$e.orderNo:=0
	$e.isFirst:=("0"="1")
	$e.articleId:=ds.Articles.query("fmUUID = :1"; "FE42BCEC-3310-4D98-A4E6-D70030FA413D").first().id
	$e.seedSeq:=1
	$e.save()
$e:=ds.Authors.new()
	$e.id:=Generate UUID()
	$e.fmUUID:="CF9C1E46-1BC5-4396-A759-AE960B707175"
	$e.name:="bbbbb."
	$e.createdAt:="2021/08/05 8:56:16"
	$e.createdBy:="splash"
	$e.updatedAt:="2021/08/05 8:56:47"
	$e.updatedBy:="splash"
	$e.orderNo:=0
	$e.isFirst:=("0"="1")
	$e.articleId:=ds.Articles.query("fmUUID = :1"; "FE42BCEC-3310-4D98-A4E6-D70030FA413D").first().id
	$e.seedSeq:=1
	$e.save()
$e:=ds.Authors.new()
	$e.id:=Generate UUID()
	$e.fmUUID:="E6436F84-5AAB-41E2-8073-3CC333D2DB2E"
	$e.name:="山田太郎"
	$e.createdAt:="2021/08/10 10:14:33"
	$e.createdBy:="splash"
	$e.updatedAt:="2021/08/10 10:14:40"
	$e.updatedBy:="splash"
	$e.orderNo:=0
	$e.isFirst:=("0"="1")
	$e.articleId:=ds.Articles.query("fmUUID = :1"; "A6F22A6C-5DAD-4C79-B594-DD4EBD41586B").first().id
	$e.seedSeq:=1
	$e.save()
$e:=ds.Authors.new()
	$e.id:=Generate UUID()
	$e.fmUUID:="FDB71878-C00F-45AE-96A5-10F2D3A73567"
	$e.name:="山田二郎"
	$e.createdAt:="2021/08/10 10:14:40"
	$e.createdBy:="splash"
	$e.updatedAt:="2021/08/10 10:14:44"
	$e.updatedBy:="splash"
	$e.orderNo:=0
	$e.isFirst:=("0"="1")
	$e.articleId:=ds.Articles.query("fmUUID = :1"; "A6F22A6C-5DAD-4C79-B594-DD4EBD41586B").first().id
	$e.seedSeq:=1
	$e.save()
$e:=ds.Authors.new()
	$e.id:=Generate UUID()
	$e.fmUUID:="6403A6F3-7601-4804-B902-1FE1A4A880A5"
	$e.name:="山田三郎"
	$e.createdAt:="2021/08/10 10:14:44"
	$e.createdBy:="splash"
	$e.updatedAt:="2021/08/10 10:14:55"
	$e.updatedBy:="splash"
	$e.orderNo:=0
	$e.isFirst:=("1"="1")
	$e.articleId:=ds.Articles.query("fmUUID = :1"; "A6F22A6C-5DAD-4C79-B594-DD4EBD41586B").first().id
	$e.seedSeq:=1
	$e.save()
$e:=ds.Authors.new()
	$e.id:=Generate UUID()
	$e.fmUUID:="C52D3EBE-94C5-4BCB-9BAD-3B9308567FE3"
	$e.name:="山田四郎"
	$e.createdAt:="2021/08/10 10:14:47"
	$e.createdBy:="splash"
	$e.updatedAt:="2021/08/10 10:14:55"
	$e.updatedBy:="splash"
	$e.orderNo:=0
	$e.isFirst:=("0"="1")
	$e.articleId:=ds.Articles.query("fmUUID = :1"; "A6F22A6C-5DAD-4C79-B594-DD4EBD41586B").first().id
	$e.seedSeq:=1
	$e.save()
$ok:=True
Return $ok
