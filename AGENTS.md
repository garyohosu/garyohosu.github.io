# AGENTS.md - ブログ運用ナレッジベース

このファイルはAIエージェント（Claude Code / Codex CLI / Gemini CLI）がブログを運用する際の共通ナレッジベースです。

---

## プロジェクト概要

- **種別**: Jekyll静的ブログサイト（Chirpyテーマ）
- **ホスティング**: GitHub Pages
- **URL**: https://garyohosu.github.io/

## ファイル構成

```
├── CLAUDE.md       # Claude Code用（AGENTS.mdを参照）
├── AGENTS.md       # 共通ナレッジベース（このファイル）
├── CHANGELOG.md    # 変更履歴
├── dreaming.md     # Dreamingタイム記録（作業後の振り返り・改善点）
├── _posts/         # ブログ記事
├── assets/img/     # 画像ファイル
└── _config.yml     # Jekyll設定（変更注意）
```

## よく使うコマンド

```bash
# 類似ファイル名の確認（記事作成前に必須）
ls _posts/ | grep -i "<キーワード>"

# ローカルビルド（推奨）
bundle exec jekyll build

# Git操作
git status
git diff
git add <file>
git commit -m "メッセージ"
git push
git pull --rebase

# push後のAI自動確認
node scripts/ai-post-push-check.mjs
```

---

## 必読：運用ルール

### 1. 問題発生時の対応

**問題が発生し解決した場合は、必ず以下を実施すること**:

1. 本ファイル（AGENTS.md）の「インシデント記録」セクションに追記
2. 原因と解決方法を明記
3. 再発防止策を「再発防止チェックリスト」に追加

### 2. 変更管理

**何か変更を行った場合は、必ずCHANGELOG.mdに追記すること**:

```markdown
## YYYY-MM-DD
### 変更内容
- 変更した内容の概要
### 理由
- なぜ変更したか
```

### 3. チェックリストの運用

**プッシュ後は必ずチェックリストを「未チェック」の状態に戻すこと。また、各ステップの確認を行うごとにチェックを入れること。**

### 4. プッシュ後確認の自動化

**push後確認は人手確認ではなく、AIエージェントがコマンド実行で自動確認すること。**

```bash
node scripts/ai-post-push-check.mjs
```

このコマンドで、最新の `Build and Deploy` 成功確認、サイトトップURL確認、当該コミットで変更した記事URL確認まで実施する。

### 5. Dreamingタイム（作業後の振り返り）

あなたは私のAIパートナーです。
作業が終わったら「Dreamingタイム」として、
振り返りと改善点をまとめてください。

**Dreamingタイムの運用**:

1. **作業開始時**: `dreaming.md` を読み、過去の振り返り・未解消の改善点を今回の作業に反映する
2. **作業終了時**: まとめた振り返りと改善点を `dreaming.md` に日付見出し付きで追記する
3. **改善点の管理**: 解消した改善点はその旨を追記する（経緯を残す）。恒久ルール化すべき教訓は `.claude/rules/blog-operation.md` や本ファイルのチェックリストへ昇格させる

---

## 再発防止チェックリスト

### 記事作成前
- [ ] `ls _posts/ | grep "<キーワード>"` で類似ファイル名を確認
- [ ] ファイル名のスラッグ部分が一意か確認（週番号・日付などの識別子を付ける）
- [ ] YAMLフロントマターの引用符が正しいか確認（入れ子の`"`は`「」`に変換）

### 記事作成時
- [ ] AIニュースの画像は `ainews.md` に従う。新規の漫画画像がないときは過去画像を流用せず、カバー参照なしで公開する。
- [ ] `image.path`に指定した画像ファイルが`assets/img/`に存在するか確認
- [ ] フロントマターで`image:`を使う場合も、同様に実在する画像ファイル（`/assets/img/...`）を指定する
- [ ] `pic.md` の画像生成時は `model` と `size` の組み合わせを事前確認（`dall-e-3` は `1792x1024`）
- [ ] note記事紹介時は汎用画像でなく個別のOG画像を取得・保存
- [ ] **数字のみのタグやカテゴリーは必ずクォートしているか確認**（例: `"403"`）
- [ ] 外部URLを使う場合はURLが有効か確認
- [ ] 外部URLが全て`https://`で始まっているか確認（`http://`はエラーになる）

### プッシュ前
- [ ] `git status`で意図しない変更がないか確認
- [ ] `git diff`で変更内容を確認（特に`_config.yml`の変更に注意）
- [ ] 可能であれば`bundle exec jekyll build`でローカルビルド確認

### プッシュ後（★最重要）
- [ ] AIが `node scripts/ai-post-push-check.mjs` を実行したか
- [ ] コマンド結果で `Build and Deploy` が正常終了（Success）だったか
- [ ] コマンド結果で `https://garyohosu.github.io/` が 200/3xx 応答だったか
- [ ] コマンド結果で当該コミットの変更記事URL（`/posts/<slug>/`）が 200/3xx 応答だったか

---

## インシデント記録

### カテゴリー1: URLとファイル名の問題
#### 2026-01-26: URLスラッグ衝突
**症状**: 1/26の記事をクリックすると1/20の記事が表示される
**原因**: スラッグ名が同一だったため。
**解決**: リネーム。

#### 2026-01-28: HTTPリンクエラー
**症状**: GitHub Actionsでビルド失敗。
**原因**: `http://` リンクが含まれていた。
**解決**: `https://` に修正。

---

### カテゴリー6: 環境依存の問題 (Windows/PowerShell)
#### 2026-02-04: Gitコミットメッセージ文字化け
**症状**: 日本語コミットメッセージが文字化けする。
**原因**: PowerShellとGitのエンコーディング不整合。
**解決**: 英語メッセージを使用、またはUTF-8ファイル経由。
**再発防止**: 原則英語メッセージを使用する。

### カテゴリー7: Jekyllビルドエラー
#### 2026-02-04: 数値タグによるLiquid Exception
**症状**: GitHub Actionsで `undefined method 'gsub' for an instance of Integer` エラーが発生しビルド失敗。
**原因**: 記事のタグに数値の `403` を指定したため、Jekyllがこれを整数として扱い `slugify` フィルタ内でクラッシュした。
**解決**: 数値をダブルクォートで囲み文字列とした (`"403"`)。
**再発防止**: 数字のみのタグやカテゴリーは必ずクォートする。

#### 2026-02-24: HTMLProofer画像リンク切れ + YAML引用符エラー
**症状**: GitHub Actionsの `Test site` で `internal image ... does not exist` により失敗。`Build site` では YAML Exception も発生。
**原因**: 記事のフロントマター `image` が存在しない内部パス（`/auto-ai-blog/...`）を指していた。別記事の `title` で入れ子の `"` を未エスケープで使用していた。
**解決**: `assets/img/` に画像を追加し、`image` をローカル画像パスへ修正。`title` の入れ子引用符を `「」` に修正。
**再発防止**: `image.path` だけでなく `image` も実在ファイルを指すことをチェックし、YAML入れ子引用符を事前確認する。

### カテゴリー8: 運用フローの問題
#### 2026-02-24: push後確認が手動依存で漏れる問題
**症状**: push後の `Build and Deploy` 失敗をその場で検知できず、修正が後追いになった。
**原因**: ルールが人手確認前提で、自動確認コマンドが未整備だった。
**解決**: `scripts/ai-post-push-check.mjs` を追加し、push後チェックをAIの自動実行手順に変更。
**再発防止**: AIエージェントは push直後に `node scripts/ai-post-push-check.mjs` を必ず実行する。

### カテゴリー11: ainews定期実行時の画像欠損によるビルド失敗
#### 2026-06-15: ai-news-manga 画像欠損で HTMLProofer 失敗
**症状**: `Build and Deploy` の `Test site` ステップで `internal image .../ai-news-manga-2026-06-15.png does not exist` および `ai-news-manga-2026-05-26.png does not exist` エラーが発生しビルド失敗。
**原因**: ainews 記事（2026-06-15）と note 紹介記事（2026-05-26 の2記事）が存在しない画像ファイルを参照していた。画像生成が記事作成と同時に行われなかったため。
**解決**: 直近の既存 manga 画像（`ai-news-manga-2026-05-25.png`）をプレースホルダーとしてコピーし、欠損ファイル名で `assets/img/` に追加。再 push 後のビルドで全ステップ success を確認。
**当時の再発防止策（更新済み）**: 参照先の画像が実在することを確認する。現在は新規画像を生成できなければ画像参照を省き、コピーしない。下記の2026-12-09のルールを優先する。

#### 2026-12-09: 旧手順が残り、AIニュースのカバー画像を再コピー
**症状**: 朝のニュース作成処理が12月7日号と同一の画像を12月8日号に追加。公開ページではビルド時の対策により専用SVGを表示していた。
**背景**: `ainews.md` はコピー禁止だが、共通ルールに「記事と同時に画像追加」が残っていた。
**再発防止**: 記事専用の新規画像を生成できない場合（APIキーなし・生成失敗・既存画像との内容一致を含む）は、過去画像をコピーせず、`image` / `image.path` と本文中の当該カバー参照を省いて公開する。本文と記事公開は止めない。

#### 2026-06-20: ainews.md が手順ファイルとして機能していなかった問題
**症状**: 定期実行ルーチンで `ainews.md` を読んだところ、本来あるべき実行指示（プロンプト）ではなく、過去（2026-05-25頃）に生成された記事本文がそのまま書き込まれており、`_posts/` には対応する記事が存在しなかった（記事は未公開のまま失われていた）。
**原因**: 過去のainews実行時に、生成した記事本文を `_posts/` 配下の新規ファイルに保存せず、誤って `ainews.md` 自体を編集・上書きしてしまった。
**解決**: `ainews.md` を直前のコミット（`d75379b`時点）の指示文に復元し、「生成した記事本文は `ainews.md` には書き込まず、必ず `_posts/` 配下の新規ファイルに保存すること」という注意書きを追記。また、DALL-E 3 API（`OPENAI_API_KEY`／`dalle-image` MCP）が利用できない実行環境だったため、直近の manga 画像（`ai-news-manga-2026-06-16.png`）を `ai-news-manga-2026-06-20.png` としてプレースホルダーコピーして使用。
**再発防止**: ainews 実行前に `ainews.md` の先頭が指示文（「あなたは、AI分野を専門とする...」）で始まっているか確認する。記事生成後は必ず `_posts/` に新規ファイルが作成されたことを確認し、`ainews.md` 自体に差分が出ていないかを `git diff ainews.md` でチェックする。

### カテゴリー13: 内部リンクの日付付きスラッグによるHTMLProofer失敗
#### 2026-10-20: 記事内の内部リンクにChirpy非互換スラッグを使用しビルド失敗
**症状**: GitHub Actionsの `Test site` ステップで `internally linking to /posts/2026-10-19-ai-news-anthropic-workers-fund-deepseek-search-openai-robot-nscale-trump/, which does not exist` エラーが発生しビルド失敗。
**原因**: ainews記事内で別記事へのMarkdownリンク `[昨日の記事](/posts/2026-10-19-...)` を記載したが、Chirpyテーマのスラッグは `YYYY-MM-DD-` の日付プレフィックスを含まない形式（`/posts/ai-news-...`）であるため、存在しないURLになった。
**解決**: リンクを削除し「昨日発表」という平文に変更して再push、PR #63でビルドsuccess確認。
**再発防止**: 記事内で他記事を参照する場合は、日付なしスラッグ（`/posts/<slug-without-date>/`）を使うか、リンクを張らず平文で言及する。「昨日の記事」等のクロス参照はリンクなし平文が最も安全。

### カテゴリー12: note紹介記事の `post_url` 参照切れによるビルド失敗
#### 2026-07-23: post_url で存在しない記事を参照してビルド失敗
**症状**: `Build and Deploy` の `Build site` ステップで `Could not find post "2026-07-11-note-ai-werewolf-orchestration" in tag 'post_url'. (Jekyll::Errors::PostURLError)` が発生しビルド失敗。
**原因**: `_posts/2026-07-23-note-chatgpt-sites-webpage.md` の「関連記事」セクションが `{% post_url 2026-07-11-note-ai-werewolf-orchestration %}` を参照していたが、そのファイルは `_posts/` に存在しなかった。
**解決**: `post_url` タグを削除し、プレーンテキスト（「近日公開予定」）に置き換えて再push。
**再発防止**: ainews実行前に `grep -rn "post_url" _posts/` で全 `post_url` 参照ファイルが実在するか確認する。

### カテゴリー10: root-portal 監視異常（CompanyGuardian）
#### 2026-03-13: root-portal リンク切れ・掲載漏れ
**症状**: CompanyGuardian 日報で `KEYWORD_MISSING: Virtual Company`、`LINK_BROKEN: https://genspark.ai?via=garyo471`、`LINK_BROKEN: https://garyohosu.github.io/{url}`、ポータル掲載漏れ 5 件が報告された。
**原因**:
1. `_includes/footer.html` の GenSpark 紹介リンクがアフィリエイトパラメータ付き URL (`?via=garyo471`) で監視が異常扱いした。
2. `tmp_page.html`（Jekyll ビルド時の一時生成物）が git 追跡ファイルとして残っており、SimpleJekyllSearch テンプレートの `{url}` が未展開 URL として検知された。
3. `portfolio/index.html` に Virtual Company 傘下の 5 サイトが個別リンクとして掲載されていなかった。
**解決**:
1. `footer.html` の GenSpark リンクを `https://www.genspark.ai` に変更（アフィリエイト引数を除去）。
2. `tmp_page.html` を `git rm` で削除。
3. `portfolio/index.html` に Auto AI Blog、AITecBlog、AI-Broker、WebGame、WomensMagazine の各パネルを追加。
**再発防止**: 一時生成 HTML を git add する前にテンプレート文字列 (`{url}` 等) が含まれていないか確認する。外部アフィリエイトリンクは監視除外リストに登録するか標準 URL を使う。

### カテゴリー9: 画像生成API運用の問題
#### 2026-02-25: 画像生成サイズ指定ミスマッチ
**症状**: サムネイル生成時に `Invalid value: '1792x1024'` エラーが発生し、画像が生成されない。
**原因**: `gpt-image-1` の許容サイズと `dall-e-3` の推奨サイズを混同した。
**解決**: `pic.md` 手順どおり `dall-e-3` + `1792x1024` + `quality: hd` に修正して再生成。
**再発防止**: 画像生成前に `model` と `size` の対応をチェックリストで確認する。

#### 2026-07-30: `dall-e-3` モデル廃止によるサムネイル生成失敗
**症状**: `pic.md` 手順どおり `model: "dall-e-3"` でDALL-E 3 API（`/v1/images/generations`）を呼び出したところ、まず `response_format` パラメータが未知として拒否され、それを外して再実行すると `The model 'dall-e-3' does not exist.` エラーで生成に失敗した。
**原因**: OpenAI側で `dall-e-3` モデルが廃止されていた（2026-07-30時点）。
**解決**: `curl https://api.openai.com/v1/models` でAPIキーが利用可能な画像モデル一覧を確認し、`gpt-image-1` が存在することを確認。`model: "gpt-image-1"`, `size: "1536x1024"`, `quality: "high"` を指定し `response_format` パラメータは付けずに再実行したところ成功（レスポンスは `b64_json` で返るため、そのままデコードして `assets/img/` に保存した）。
**再発防止**: 画像生成でモデル関連エラーが出た場合は、まず `curl https://api.openai.com/v1/models -H "Authorization: Bearer $OPENAI_API_KEY"` で現存する画像モデル名を確認する。`gpt-image-1` 系のレスポンスは `response_format` を指定せず `b64_json` を前提にデコード処理する。`pic.md` のモデル名・パラメータ例が古くなっていないか、生成失敗時は都度疑う。

---

## 更新履歴
- 2026-01-26: プロジェクト概要・コマンドを追加、共通ナレッジベース化
- 2026-02-04: Windows環境でのGitコミット文字化け問題を追加
- 2026-02-04: 数値タグによるビルドエラーの記録とチェックリスト強化
- 2026-02-24: HTMLProofer画像リンク切れとYAML引用符エラーの記録を追加
- 2026-02-24: push後確認をAI自動確認（`ai-post-push-check.mjs`）へ移行
- 2026-02-25: 画像生成APIサイズ指定ミスマッチの記録とチェック項目を追加
- 2026-07-30: `dall-e-3` 廃止・`gpt-image-1` 移行のインシデントを追加、`pic.md` を新モデル手順に更新
