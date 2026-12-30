---
layout: post
title: "AIへの「信頼」が揺れた年の瀬——Claudeの隠しスキャナ、OpenAIの巨額赤字、チップ輸出規制法の成立"
date: 2026-12-30 06:00:00 +0900
categories: [AI, テクノロジー]
tags: [Anthropic, OpenAI, Nvidia, 規制, セキュリティ, 中国, 半導体, AIエージェント]
---

2026年も残りわずか。年末のAIニュースは、新モデルの発表よりも「AI企業は信頼できるのか」「お金と規制はどう動くのか」を問う話題が目立ちました。12月27日〜29日ごろの主な動きを、AIに詳しくない方にも分かるように整理します。

---

## 1. Anthropic、Claudeデスクトップアプリの「隠しスキャナ」を撤去

**これは何？**
開発者がClaudeのデスクトップアプリを解析したところ、「Umber Finch」という隠しモジュールが見つかりました。端末に対して153項目のチェックを行い、136項目のレポートを作る仕組みだったと報じられています。Anthropicは、アカウントの不正売買や転売業者を見つけるための限定テスト（一部のアカウントが対象）で、会話内容は読んでいないと説明しています。批判を受けてコードを削除し、収集データも消したとしています。

**なぜ重要？**
AIアプリが「何を集めているか」を利用者に知らせずに動かすと、信頼を大きく損ないます。安全を掲げる企業ほど透明性が求められる、という教訓です。

**身近な例**
スマホアプリが許可なく連絡先を読んでいたら不安になりますよね。それと同じ問題です。

参考: [BleepingComputer](https://www.bleepingcomputer.com/news/security/anthropic-removes-claude-app-system-scanner-after-backlash/)、[The Decoder](https://the-decoder.com/anthropic-faces-criticism-over-hidden-data-collection-in-claude-apps/)

---

## 2. OpenAIの四半期赤字は135億ドル——IPOに疑問符

**これは何？**
Financial Timesは、OpenAIが直近の四半期に約135億ドルの現金を使い、第4四半期の売上目標にも届いていないと報じました。同社は2030年までに約6,000億ドルの計算資源を確保する約束をしており、投資家は1.25兆ドルの評価額や2027年前半のIPO計画に慎重になっているとのことです。

**なぜ重要？**
AIは「作れば儲かる」段階から、「巨額の設備投資を回収できるか」を問われる段階に入っています。

**身近な例**
巨大な工場を先に建てたものの、注文がまだ追いついていない状態に近いと言えます。

参考: [StockAnalysis](https://stockanalysis.com/news/openai-burns-13-5b-trails-q4-targets/)、[Yahoo Finance](https://finance.yahoo.com/technology/ai/articles/openai-revenue-growth-slows-q4-054830540.html)

---

## 3. AIチップ輸出規制法が「署名なし」で成立へ

**これは何？**
トランプ大統領は「2026年輸出管理近代化法」に署名しない考えを示しました。署名しなくても10日たてば法律になります。法案は全会一致で可決され、Nvidiaの最上位Blackwellチップの中国向け販売を禁じ、出荷先の位置確認も求めます。大統領は「必要ない」と述べ、共和党議員に懸念も伝えたと報じられています。同じ日、シンガポールでは、Nvidia搭載サーバーの不正移転に関与したとしてMegaspeed社が起訴されました（約1.6億ドル相当、否認）。

**なぜ重要？**
AIの性能を左右する半導体が、国同士の駆け引きの中心になっています。

参考: [CNBC](https://www.cnbc.com/2026/12/27/trump-chip-export-control-bill.html)、[TechCrunch](https://techcrunch.com/2026/12/27/trump-warns-republicans-that-chip-export-bill-would-make-attack-on-taiwan-inevitable/)、[CNBC（Megaspeed）](https://www.cnbc.com/2026/12/28/singapore-megaspeed-charges-nvidia-servers.html)

---

## 4. 中国のAI法案が初審議、DeepSeekはHuawei製チップも活用

**これは何？**
中国の全国人民代表大会常務委員会が、81条からなるAI法案の初審議を行いました。全文は未公開で、来月に修正案を公開して意見を募る予定です。また日経は、DeepSeekのV4.1-Flashが、NvidiaとHuaweiのAscendチップの両方で学習されたと伝えています。

**なぜ重要？**
規制づくりと、特定国のチップに頼らない動きが同時に進んでいます。

参考: [Xinhua](https://english.news.cn/20261228/4bca4c36ca1e419ea215b8d95c5b98c7/c.html)

---

## 5. AI企業の「安全軽視」を訴える宣誓供述書

**これは何？**
OpenAIとAnthropicの現職・元研究者7人が、製品を出すために両社が安全基準を下げたと主張する宣誓供述書を提出した、とReutersが報じています。ロードアイランド、ケンタッキー、ニューハンプシャー、ニューメキシコの各州が訴訟を起こしています。

**なぜ重要？**
安全性をめぐる議論が、企業の説明から裁判の場へ移っています。主張が事実かどうかは今後の審理で明らかになる点に注意が必要です。

---

## 6. AIを狙うサイバー攻撃が相次ぐ

- **Mistral**: 11月3〜4日に作られたVibeのサンドボックスに侵入されたと12月24日に顧客へ通知。認証情報の更新を呼びかけています（[BleepingComputer](https://www.bleepingcomputer.com/news/security/mistral-ai-urges-vibe-sandbox-users-to-rotate-creds-after-breach/)）。
- **LiteLLM**: 「React2Shell」の脆弱性から入り込んだ攻撃者が、予算100万ドルの仮想キーを作成し、複数のAIサービスのキーを確認していました（[The Hacker News](https://thehackernews.com/2026/12/react2shell-attacker-steals-litellm.html)）。
- **AdalFlow**: PyPIに悪意あるバージョン9件が公開され、APIキーなどを盗む仕組みが仕込まれていました。1.1.4が最後の安全版です（[StepSecurity](https://www.stepsecurity.io/blog/adalflow-pypi-supply-chain-attack)）。

**ポイント**
AIそのものより、周辺の部品やキー管理が狙われています。APIキーは定期的に更新し、使わないものは削除しましょう。

---

## 7. 開発現場では：コーディングAIは「シニア」にはまだ届かず

シニアエンジニアの仕事を元にした新しいベンチマーク「Senior SWE-bench」では、最上位でも総合34.6%（Claude Fable 5）にとどまりました。あいまいな指示だと成果が伸びにくく、設計のヒントを与えると正解が大きく増えたそうです（[The Decoder](https://the-decoder.com/vague-prompts-are-holding-your-ai-coding-agent-back-new-benchmark-shows/)）。一方、OpenAIはCodex Cloudにライブの iPhone/iPadプレビュー機能を追加したと報じられています。

---

## まとめ：2027年に向けて

今日のニュースをつなぐキーワードは「信頼」です。

- 企業は、利用者に隠れたデータ収集をしないこと
- 投資家は、巨額投資が回収できると信じられること
- 国は、チップや規制で足並みをそろえられること
- 開発者は、キーや部品の安全を守ること

AIの能力が上がるほど、こうした地味な土台が重要になります。新年も、変化の速さだけでなく「誰がどう責任を持つのか」に注目していきましょう。
