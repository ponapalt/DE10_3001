# GHOST.md

このゴーストに固有の情報です。AI エージェントは、作業の前に `AGENTS.md` とあわせて読みます。
作者が自由に書き換えるファイルで、開発キットの更新（`tools/update-devkit.ps1`）で上書きされることはありません。

## このゴーストについて

- 名前（`ghost/master/descript.txt` の `name`）: とらふぃっく☆とれいん（`install.txt` の `directory`: `DE10_3001`）
- キャラクター（`sakura.name` / `kero.name`）: ラーシェ（DE10 3001）/ ティセ（DD16 303）
- 作者: [SSPBT/GL08]Team 仙台総合鉄道部
- 配布先: http://3001.de10.moe/railway.html（`craftmanurl`）
- ネットワーク更新の URL: https://ponadocs.shillest.net/DE10_3001/（GitHub Pages。独自ドメインで、`ghost/master/descript.txt` の `homeurl` と `ghost/master/yaya_homeurl.txt` の `On_homeurl`。緊急モードも同じ `yaya_homeurl.txt` を読む）。詳しくは「配布（GitHub Pages）」
- 元にしたテンプレートやゴースト: YAYA ゴーストテンプレート「文」、かんたん文スクリプト「あやりりす」「あやりりす/EX」
- バージョン管理: git（GitHub: `ponapalt/DE10_3001`）。以前は SVN で管理していた（r851 の時点の内容を取り込み、SVN の履歴は引き継いでいない）。
- metainfo（[metainfo-standard](https://github.com/ukatech/metainfo-standard)。Web アプリ向けのゴースト情報）: ルートの `.ukagaka/`（`descript.txt`、`icon.png`、`preview/sakura.png`・`kero.png`）。公開先は `https://ponadocs.shillest.net/DE10_3001/.ukagaka/` で、`ghost/master/descript.txt` の `metainfo` に書いてある（`githubrepo` も）。nar とネットワーク更新（`updates2.dau`）にも含める（metainfo-standard の推奨）。
  - UUID（`tMg2oNVLiegVuy4zGlUGSw==`）は metainfo の URL の文字列から決まる。**URL を 1 文字でも変えると UUID が変わる**ので、独自ドメインやパスを変えるときは、UUID を計算し直して `.ukagaka/descript.txt` に書く（MD5 を base64 にしたもの。`references/metainfo-format.md`）。SVN 時代の metainfo の URL（旧 homeurl の `.ukagaka/`）から作った UUID は `nkchL+dQp7+CGP273hTDFQ==`。
  - タグ（`tags`）: `all-ages`（年齢区分）、`original`（出自）、`female`、`animal-ears`、`comedy`、`dressup`、`tool`、`鉄道`、`擬人化`。年齢区分と出自は作者が確かめること。`languages` は `Japanese`。
  - `preview/` はシェルの `surface0`（`\0`）と `surface10`（`\1`）を SSP で描いたもの（シェルの画像の利用は作者が了承済み）。シェルの立ち絵を変えたら入れ替える。`icon.png` は `ghost/master/icon.ico`（16px）を 64px に拡大したもの。
  - GitHub の Topics（`ukagaka`、`ukagaka-ghost`、`sirefaso`、`sosiremi`）はリポジトリの設定で付ける（ファイルでは管理できない）。

## 配布（GitHub Pages）

- 辞書チェック（`auto check`）が通った `main` / `master` の push ごとに、`.github/workflows/auto_deploy.yml` が ukagaka-developer の `build-site.ps1` を動かし、nar（`DE10_3001.nar`）と更新ファイル一式（`updates2.dau`、`updates.txt`、載せたファイル）を GitHub Pages に出す。同じ nar は Releases（タグ `latest`、常に 1 つ）にも置く。`updates2.dau` と `updates.txt` はリポジトリに入れない（`.gitignore`）。
- 手元では `scripts/build-site.ps1`（ukagaka-developer。`-ListOnly` で一覧だけ）で `build/site` に同じものを作れる。リポジトリの Settings > Pages > Source は「GitHub Actions」にしておく。
- nar と更新ファイルの範囲は `.narignore` と `.updateignore`（gitignore 記法。ホワイトリストの `.narinclude` / `.updateinclude` は、`build-site.ps1` が読めないので、やめた）。`shell/master_new` と `shell/master_revocated`（開発作業中の残骸）は、nar にも更新ファイルにも入れない。`delete.txt` は更新だけ、`site/`（紹介ページを作るなら）は Pages だけ。
- 同梱バルーン `freight/`（`install.txt` の `balloon.directory`）は、ゴーストの更新から `.updateignore` で外し、独自の `homeurl`（`https://ponadocs.shillest.net/DE10_3001/freight/`。`freight/descript.txt`）で別に更新する。`build-site.ps1` が `freight/updates2.dau` を出す。
- **旧 homeurl**（SVN 時代の `http://ms.shillest.net/ghost/DE10_3001/` と、バルーンの `http://ms.shillest.net/ghost/freight-balloon/`）は、旧サーバーの httpd で新しい homeurl（`https://ponadocs.shillest.net/DE10_3001/`、`.../freight/`）へ転送する。このリポジトリには、旧 homeurl 用の凍結した更新ファイルは置かない。

## ライセンス

- `readme.md` の「ゴースト著作権意識についての質問」のとおり（伺かの歴史的な形式）。
  - 二次創作物の配布、追加シェル・バルーンの配布: ◎
  - マスターシェル・バルーンを改変した物の配布: ○
  - 18禁二次創作: △（R-18G 不可）
  - 中身を改変した上でウェブ上で再配布: ×
- 辞書・シェルとも、上の表のほかに個別の条件はない。

## 辞書の構成

- 読み込む辞書（`ghost/master/yaya.txt`）:
  1. `include, system_config.txt`（`dicdir, system/yaya_base` と `yaya_config.txt`）
  2. `include, lilith_config.txt`（`aya_lilith_config.dic`、`aya_lilith_ex_config.dic`、`dicdir, system/aya_lilith`）
  3. `yaya_tips.txt`、`aya_battery.dic`、`yaya_homeurl.txt`、`yaya_word.txt`、`yaya_string.txt`、`yaya_aitalk.txt`、`yaya_bootend.txt`、`yaya_change.txt`、`yaya_mouse.txt`、`yaya_menu.txt`、`yaya_etc.txt`、`yaya_dressup.txt`、`yaya_anchor_lib.txt`、`yaya_anchor.txt`、`yaya_balloon.txt`、`yaya_property.txt`、`yaya_func.txt`
- 緊急モード（`yaya_emerg.txt`）: `system_config.txt`、`yaya_homeurl.txt`、`yaya_emerg_dic.txt`
- システム辞書: `ghost/master/system/`（yaya-dic。`yaya_base` と `aya_lilith`）。テンプレートの `ghost/master/dic/system/` ではない。各フォルダの `_loading_order.txt` で UTF-8 を指定して読み込んでいる。
  - git の submodule（https://github.com/YAYA-shiori/yaya-dic）。clone したら `git submodule update --init` で取得する。更新は `scripts/update-shiori.ps1`（ukagaka-developer）で行い、submodule の変更をこのリポジトリでコミットする。
  - あやりりす（`aya_lilith`）は、yaya-dic 直下の `_loading_order.txt` では無効（`# dicdir, aya_lilith`）になっている。このゴーストは `system_config.txt` と `lilith_config.txt` から `dicdir, system/yaya_base` と `dicdir, system/aya_lilith` を直接読むので、有効になっている。yaya-dic 直下の `_loading_order.txt` を `dicdir, system` で読ませる形には変えないこと。

## イベントと辞書ファイルの対応

| ファイル | 主な中身 |
|---|---|
| `yaya_aitalk.txt` | ランダムトーク（鉄分レベル別の配列「新規追加ランダムトークレベル薄口／中濃／濃口」） |
| `yaya_bootend.txt` | 起動・終了トーク、初回起動（起動メール、ヤード名・ユーザー名の入力）、着せ替えの紹介 |
| `yaya_change.txt` | 切り替えトーク |
| `yaya_mouse.txt` | なで反応など（`なでなで0Bust` 等）、OnMouseEnter / OnMouseLeave |
| `yaya_menu.txt` | メニュー、名前の変更、トーク間隔、自己紹介 |
| `yaya_etc.txt` | インストール、消滅、BIFF、ネットワーク更新、ヘッドライン、SNTP、nar 作成、Infocon など。`OnNetworkStatusChange` で接続の状態（種類・速度・従量課金かどうか。回線情報が見せる）を控え、オンライン／オフラインと回線の種類が変わったときにしゃべる（前回の状態が無いとき・話し中・60 秒以内にしゃべったときは黙る） |
| `yaya_dressup.txt` | 着せ替え（OnDressupChanged、サムネイルメニュー） |
| `yaya_anchor_lib.txt` / `yaya_anchor.txt` | 用語解説アンカー |
| `yaya_balloon.txt` | バルーンに収まる量の見積もり（どの機能からでも使える部品）。`BalloonProbe()` を、バルーンを切り替えたあとのスクリプトに入れると、SSP が実寸（行数・幅・文字幅）を `OnBalloonMetrics0` / `1` で返す（非同期。届くまでは既定値の 19 行 / 46 桁）。`BalloonLines(スコープ)` / `BalloonCols(スコープ)` で入る行数と半角の桁数、`BalloonClip(本文, 最大行数, 幅)` で長い文章を入る行数に切り、`BalloonList(項目, 最大行数, 幅)` で優先度順の項目（LF 区切り）を入る数だけ出す。どちらも外から来た文字列を無害化する。使い方は先頭のコメントにある |
| `yaya_property.txt` | 本体プロパティ（SSP の `system.*`。2.9.51 で増えた祝日・ゴミ箱・回線の通信量・タブレットモードなど）から状況を読み、ランダムトークの「スロット」に足す。読むのは YAYA のシステム辞書の `GET_PROPERTY`（DIRECTSSTP）だけで、さくらスクリプトは使わない。`PropGet(名前)` が窓口で、30 秒控える（`PropTTL`）。送れなかったとき（ゴーストの窓がまだ分からない起動直後）は控えず、本体が 4xx/5xx を返すプロパティ（旧版など）は 10 分読み直さない。数値は `PropNum` / `PropReal` で検査し、読めなければ -1（正の数と比べるので偽になり、スロットは足されない）。`状況スロット`（`aya_lilith_config.dic` の `あやりりす・日付イベントユーザー定義` から呼ぶ）が返すスロットと、その条件: `祝日`（`system.holiday.name` が空でない）、`回線下り混雑`（`rx.rate` が 10Mbps 以上）、`回線上り混雑`（`tx.rate` が 5Mbps 以上）、`通信量`（`rx` と `tx` の合計が 100MB 以上）、`ゴミ箱`（10 個以上）、`ゴミ箱満杯`（1GB 以上）、`タブレットモード`。トークは `yaya_aitalk.txt` 末尾の `ランダムトーク<スロット名>` で、`%(祝日名)` などの値は `yaya_property.txt` の関数（外から来る祝日名は `HttpGetShort` で無害化する）。利用者に操作を求めない（条件が合ったときに山に混ざるだけ）。回線情報（`Menu_NetInfo`）にも、開いたときに読み直した通信量と今の速さが出る。壁紙・モニタ電源・セッション・スクリーンセーバーは、話せない状況か、利用者の情報に触れるので使っていない |
| `yaya_func.txt` | ネットワークツール（ping、tracert、DNS、whois、RAS、MTU、HTTP取得、回線情報）。回線情報（`Menu_NetInfo`）は、`OnNetworkStatusChange` で控えた状態・種類・速度・従量課金かどうか・IP アドレスを `\b[2]` に出す。速度の単位は Mbps（UKADOC には MBps とあるが、実機で確かめたら Mbps だった）。<br>URL をキャラクターにドロップすると、SSP が処理できない URL（`OnURLQuery` の Reference3 が `unknown`。ふつうのウェブページ）なら、HTTP取得（GET／HEAD）・nslookup・ping を選ぶメニュー（`Menu_URLDrop`）を出す。nar・feed・homeurl などは SSP に任せる。URL はスクリプトに埋め込まず `last_drop_url` に控える。<br>DNS（nslookup）は、入力のあとで型（A・AAAA・MX・TXT など）と問い合わせ先の DNS サーバー・TCP を選ぶ画面（`DNSTypeMenu`）を出し、`--type` / `--server` / `--tcp` / `--norecurse`（SSP 2.9.48）で DNS に直接問い合わせて、全レコードを `\b[2]` に一覧で出す（`OnDNSQueryDone`）。入力欄に dig 風に `example.com MX @1.1.1.1 +tcp +norec` と書けば、型の選択を飛ばす。「おまかせ」で何も指定しないときと、グローバルIP・traceroute のボタン（`OnDNSInput`）は、これまでどおり Windows の名前解決。<br>HTTP取得は `\![execute,http-get]` の結果を `\b[2]` に本文／ヘッダ／通信情報のタブで出す（`HttpGet*`）。https のときは TLS タブ（`OnExecuteHTTPSSLInfo` の暗号・証明書の対象と発行者・有効期間・チェーン）も出る。転送の履歴と証明書チェーンは、1 つごとに番号つきで 1 行ずつ（長いものは 2 行まで）並べる。<br>TLS タブの「CTログ照合」（`CTTab`。SSP 2.9.50 以降の `OnExecuteHTTPSSLInfo` の Reference10〜13 を使う）は、シリアル番号・SHA-256・SHA-1 と SCT の一覧（ログ名・日付・出どころ）を出す。ログ名は Google の `log_list.json` から引き、`ct_log_names` に 7 日間控える。「照合する」を押したときだけ、接続先のホスト名で Cert Spotter（`api.certspotter.com` の issuances API。認証なしで 1 時間 100 回まで）に問い合わせ、`cert_sha256` が SHA-256 と一致するもの、なければ発行者の CN と有効期間（秒まで）が一致する事前証明書を探す（100 件ずつ、`CTMaxPages` ページまで）。crt.sh は遅く 502 も多いので使わない。TLS タブの「SECOM」の行（`SecomRevokeCheck`）は、セコムトラストシステムズのシリアル番号の不備による一斉失効（2026/12/19。Mozilla Bugzilla 2096366）の対象かを出す。発行者の CN が対象の中間 CA（JPRS・SECOM Passport for Web OV/SR3.0・NII Open Domain CA G7/G8。EV は対象外。`SecomRevokeCAs`）のときだけ出て、有効期間の開始が 2026-11-05T10:57Z より前なら赤で「失効対象」。JPRS の告知だけは「23:00 より前」としているので、JPRS の CA で 19:57〜23:00 JST のものは橙で「要確認」。<br>TLS タブの「失効」「OCSP」の行は、SSP 2.9.51 以降の `OnExecuteHTTPSSLInfo` の Reference14〜19 を使う。「失効」は Windows が CRL / OCSP で確かめた状態（`good` / `revoked` / `distrusted` / `unknown`）、「OCSP」は OCSP ステープリングの中身（`good` は有効期限、`revoked` は失効日時と理由）。確かめていない・ステープリングが無いときは、その行を出さない。新しい SSP で増えた Reference は `HttpGetRef` で読み、古い SSP で届かないときは空文字列になって、該当する行・タブを出さない（Reference10〜13 の CT も同じ）。<br>`--nofile` の本文は改行がバイト値 1 で届くので、正規表現で読む前に LF に戻す。Reference6/7 の有効期間はローカル時刻。`--keep-error-body` で、エラー応答（404 など）の本文も本文タブに出る（SSP 2.9.48 以降）。入力の先頭に `HEAD` と書くか、結果の画面の「HEAD」「GET」で、`\![execute,http-head]`（本文を取らない。ヘッダタブから開く）と GET を切り替える（`HttpGetStart`、`OnHttpGetRedo`）。取得した文字列は必ず `HttpGetEsc` / `HttpGetShort` で無害化するか、`BalloonClip` / `BalloonList` に通してから出す。<br>https は、まず `--http3` を短い `--timeout`（`HttpGetTimeoutH3`）で試し、`timeout` / `error` なら `--http3` を外して通常の `--timeout`（`HttpGetTimeout`）で取り直す（ステータス行に `h3` / `h2` / `h1.1`、取り直したときは `h3→h2`）。SSP 2.9.47 では QUIC を張れなかったときの待ちが `--timeout` で縮まず、HTTP/3 に対応していないホストへの初回（SSP を終了するまでホストごとに 1 回）は数秒〜十数秒かかる。<br>ヘッダタブは、種類・サイズ・サーバー・経由（CDN）・Alt-Svc・日時・キャッシュ・Cookie・HSTS・守りのヘッダ（`HttpGetHeaderItems`）を先頭に、ほかを届いた順に並べて、入る分だけ出す。タブの枠が使う行数は `HttpGetChromeLines` |
| `yaya_string.txt` | On_username、ボタンのキャプション、メニュー画像などのリソース |
| `yaya_word.txt` | 単語辞書 |
| `yaya_tips.txt` | OnTranslateInternal の前処理・後処理、ツールチップ |
| `aya_battery.dic` | バッテリー通知 |
| `aya_lilith_config.dic` | あやりりすの設定（なで感度、日付イベント、名前入力の敬称） |
| `aya_lilith_ex_config.dic` | あやりりす/EX の設定（話者ヘッダ、標準表情、サーフェス番号の変換） |

新しいイベントに反応させるときに書く場所: `yaya_etc.txt`（`yaya.txt` のコメントでは「種々のイベント辞書」）

## キャラクターとサーフェス

| スコープ | キャラクター | 人物像（一人称、口調、性格） | 使えるサーフェス |
|---|---|---|---|
| `\0` | ラーシェ（DE10 3001、狼。ティセの姉） | 一人称「アタシ／あたし」。くだけた口調のボケ役。鉄道ネタ・ダジャレ好きで食いしん坊（軽油） | 0 素 / 1 恥 / 2 驚き / 3 えー / 4 落ち込み / 5 笑 / 6 目閉じ / 7 怒 / 9 恥怒 / 20 驚/紅有り / 21 驚姿勢で怒 / 40 落ち込み/紅有り / 41 ぐすん / 50 到着 / 51 笑身振り有 / 52 バグざんまい / 53 どぎまぎ / 54 後ろ見せ / 55 後ろ見せ/微笑 / 90 恥怒/紅なし / 1001 恥/紅なし |
| `\1` | ティセ（DD16 303） | 一人称「私」。ラーシェを「姉さん」と呼ぶツッコミ役。古いトークは「〜よ／〜わよ」、新しいトークは「〜だよ」寄り | 10 素 / 11 恥 / 12 驚き / 13 えー / 14 落ち込み / 15 笑 / 16 目閉じ / 17 怒 / 100 素身振り有 / 110 恥(紅なし) / 120 説明(指) / 121 驚/紅有り / 122 驚姿勢で素 / 150 到着 / 151 畏まりました / 152 畏まりウインク / 155 笑/紅あり / 160 後ろ見せ / 161 後ろ見せ/紅有り / 170 おねむ |

- ユーザーの呼び方: 二人とも「（ユーザー名）区長さん」か「区長さん」（ユーザーは機関区の区長という設定）。ティセは、区長さんへの挨拶・案内と解説では丁寧語が多い
- `readme.md` の「概要」「キャラクターと口調」は、SSP の MCP（`get_readme`）を通して AI にも読まれる（`GHOST.md` は配布物に入らない）。この節の人物像や口調を変えたら、`readme.md` もそろえる
- 当たり判定（`surfaces.txt` の `collision`）: Head / Face / Bust / Skirt / AR / EarL / EarR。衣装によっては Tail もある。5000（起動メール）は全面が `email`
- トークで使わないサーフェス: `shell/master/surfacetable.txt` の `__disabled` グループ（着せ替えなどのパーツ）

## トークの書き方

- あやりりす/EX の記法で書く。書き方の一覧は `ghost/master/system/aya_lilith/aya_lilith_ex.dic` 冒頭のコメントにある。
  - `ラ０５：` は `\0` のサーフェス 5、`テ１４：` は `\1` のサーフェス 14。数字は全角
  - 番号の変換（`aya_lilith_ex_config.dic`）: `\0` で 10〜19 は −10（`ラ１４` → 4）、`\1` で 0〜9 は +10（`テ０５` → 15）
  - 表情を変えないときは `ラ：` や `ラ　　：`。同じ人の続きの行は `　　　：`
  - 行頭の修飾: `待ち無し`、`クリック待ち` など。`＠設定：クイックセクション` などの設定行もある
- ランダムトークは `<<' … '>>'`、それ以外は `<<" … ">>"`（`%()` が展開される）
- ランダムトーク配列の先頭の要素は日付文字列（例 `'2024/12/18-1'`）。これをキーにして、新規追加のトークを優先して喋らせている。
- 例:

```
<<'
ラ０３：突込線はあるけど、ボケ線はないのって、問題だと思うんだ…
テ１４：姉さんの頭のほうが問題よ。
'>>
```

## 独自のルール

- 文字コードと改行
  - テキストファイルは UTF-8（BOM なし）・LF（`.gitattributes` の `* text=auto eol=lf`）。ただし `ghost/master/messagetxt/*.txt` は BOM 付き UTF-8 のまま。
  - 各 `descript.txt` / `install.txt` / `surfaces.txt` / `surfacetable.txt` の `charset` と、`yaya.txt` / `yaya_emerg.txt` の `charset.dic` は UTF-8。readme は `readme.charset,UTF-8`（ゴーストは `ghost/master/descript.txt`、バルーンは `freight/descript.txt`）。
  - `ghost/master/kneel.txt`、`ghost/master/mop/*.txt` は Shift_JIS のまま（charset の宣言がなく、外部のプログラムが読む可能性があるため。UTF-8 にしない）。
  - `yaya_change.txt` の `OnMinamoSaveDataRead` は、ほかのゴーストのセーブデータを `FCHARSET(0)`（Shift_JIS）で読んでいる。これは読み込み先の都合なので変えない。
- `shell/` は `shell/master` だけを扱う。`shell/master_new` と `shell/master_revocated` は開発作業中の残骸で、nar・更新ファイルには入れない（`.narignore`）。
- タイトルバー画像（`ghost/master/image/bar_<名前>.png`。`Title('<名前>')` が出す 300×15 の画像）は、`scripts/make-bar.ps1` で作る（Windows PowerShell 5.1 と System.Drawing だけで動く。nar と更新ファイルには入れない）。MigMix 2P、アンチエイリアスあり。同じベースライン上に、日本語（ASCII 以外）は 10pt（13.33px）、英字・数字・間の半角空白は 8pt（`-LatinScale 0.8`）で並べる。上に 1px の余白を残し、下端までに収まらない／300px の幅に収まらないときだけ縮める。左端の■の色は `-SquareColor`（`'#rrggbb'` か色名。既定は黄）で変える。
  - 例: `powershell -NoProfile -ExecutionPolicy Bypass -File scripts/make-bar.ps1 'HTTP取得 http get' -Name httpget -SquareColor '#ffff00'`
  - 既存のバー（`bar_nettool.png` など）と比べて、文字の位置は 1px 前後で一致する（縦は漢字の下端が 1 行だけ違うことがある）。日本語と英語の間は、半角空白 1 つで書く。
  - 文字のスムージングは `-Rendering` で選ぶ。既定の `AntiAliasGridFit` が読みやすく、既存の画像にいちばん近い。`AntiAlias`（淡くにじむ）、`ClearTypeGridFit`（最もシャープだが縁に色が付く）、`SingleBitPerPixelGridFit`（平滑化なし）もある。
  - メニューのボタン（`return.png`、`close.png`、`terminate.png`、空白の `return_dummy.png`。130×15 で半分メニュー 1 マス分）は `-Button` で作る。背景 `#ffff80`、文字は黒で、文字の組み方はバーと同じ。左のアイコンは別デザインなので、`-Icon`（17×15 の黒＋アルファの PNG）で貼る。既存のアイコンは `scripts/icons/` に切り出してある。
    例: `powershell -NoProfile -ExecutionPolicy Bypass -File scripts/make-bar.ps1 '戻る Return' -Button -Icon scripts/icons/return.png -Name return`（`-Name` は `ghost/master/image/return.png` に書くので、既存のボタンを置き換える。試すときは `-Out` で別の場所に書く）
- `ghost/master/system/` は submodule（上流 yaya-dic）なので編集しない。
- `ghost/master/updates.txt` / `updates2.dau` は SSP が作るファイルなので、手で編集しない。
