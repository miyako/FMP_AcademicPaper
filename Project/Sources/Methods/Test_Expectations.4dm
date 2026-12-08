//%attributes = {"invisible":true}
// Expected values transcribed from the FileMaker dump (stored calculations) and
// from screenshot 2 (display author lines; separators pixel-verified).
// Populates $expected with, per article fmUUID: biblio (c書誌事項), authors
// (c著者名), kw (c書出用キーワード).
#DECLARE($expected : Object)

$expected.biblio:=New object()
$expected.authors:=New object()
$expected.kw:=New object()

$expected.biblio["C26F029C-E2D1-4560-86F4-F2A083BED903"]:="英文作成支援ツールとしての用例 文検索システムESCORT.情報管理. 2008, p. . "
$expected.authors["C26F029C-E2D1-4560-86F4-F2A083BED903"]:="松原茂樹、加藤芳秀、江川誠二、"
$expected.kw["C26F029C-E2D1-4560-86F4-F2A083BED903"]:="abc | 抄録 | キーワード | ソート | 検索"
$expected.biblio["0C15B729-5BCA-4951-8F73-1A8CFA5B4D80"]:="特集,東アジア環境共生系:黄砂は何を運んでくるのか.科学. 2008, vol. 78, no. 7, p. 729-735. "
$expected.authors["0C15B729-5BCA-4951-8F73-1A8CFA5B4D80"]:="岩坂泰信、"
$expected.biblio["66B96630-7FB8-49F9-B416-16AA498B386C"]:="Struc- ture of the Ebola virus glycoprotein bound to an antibody from a human survivor.Nature. 2008, vol. 454, no. 7201, p. 177-182. "
$expected.authors["66B96630-7FB8-49F9-B416-16AA498B386C"]:="Lee, Jeffrey E.；Fusco, Marnie L.；Hessell, Ann J. et al."
$expected.biblio["C3B0B1E6-7172-41E1-BCA9-7017637719BF"]:="英文作成支援ツールとしての用例 文検索システムESCORT.情報管理. 2008, no. 4, p. 12 doi : 10.1241/johokanri.51.251. http://joi.jlc.jst.go.jp/JST. JSTAGE/johokanri/51.251. "
$expected.authors["C3B0B1E6-7172-41E1-BCA9-7017637719BF"]:="やまださぶろう、やまだたろう、松原茂樹、ほか"
$expected.biblio["FE42BCEC-3310-4D98-A4E6-D70030FA413D"]:="Differential recruitment of pre-mRNA splicing factors to alternatively spliced transcripts in vivo.PLoSBiol. 2005, vol. 3, no. 11, p.  doi : 10.1371/journal.pbio.0030374. http://biology.plosjournals.org/perlserv/?request=get-document &doi=10.1371/journal.pbio.0030374. "
$expected.authors["FE42BCEC-3310-4D98-A4E6-D70030FA413D"]:="Mabon, S. A.；Misteli, T.；aaaaa. et al."
$expected.biblio["1BFA2D22-0882-414C-9F8F-8DA84AF12D1E"]:="グローバルスタンダードと国家戦略.NTT出版, 2005, 272p., ISBN4-7571-4100-9. "
$expected.authors["1BFA2D22-0882-414C-9F8F-8DA84AF12D1E"]:="坂村健、"
$expected.biblio["50ED3B5B-A744-4CC3-8DEE-5223802AC9CD"]:="Understanding Molecular Simulation: From Algorithms to Applications. 2nd ed..Academic Press, 2002, 664p. "
$expected.authors["50ED3B5B-A744-4CC3-8DEE-5223802AC9CD"]:="Frenkel, D.、Smit, B.、"
$expected.biblio["A6F22A6C-5DAD-4C79-B594-DD4EBD41586B"]:="論文の題名論文の題名論文の題名論文の題名論文の題名論文の題名雑誌名雑誌名雑誌名雑誌名雑誌名雑誌名雑誌名雑誌名., 2021, p. "
$expected.authors["A6F22A6C-5DAD-4C79-B594-DD4EBD41586B"]:="山田三郎；山田太郎；山田二郎 et al."
$expected.kw["A6F22A6C-5DAD-4C79-B594-DD4EBD41586B"]:="あああ | ううう | おおお | あうお | ききき"

