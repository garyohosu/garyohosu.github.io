---
title: "AIが暗号を破り、Amazonが開放し、欧州が規制した日——2026年12月5日AI最前線"
date: 2026-12-05 06:00:00 +0900
categories: [AI, News]
tags: [OpenAI, Anthropic, Amazon, "EU AI Act", 暗号化, エージェント, Cognition]
image:
  path: /assets/img/ai-news-manga-2026-12-05.png
  alt: AI最新ニュース漫画イラスト
---

12月に入り、AIをめぐる動きが一気に加速しています。AIが暗号を解読し、Amazonが1.1兆パラメータのモデルを無償公開し、欧州では新たな規制が施行された——今週最初の数日だけで、AIが「技術」から「社会インフラ」へと転換したことを実感させるニュースが相次ぎました。

---

## 1. AI、インターネット暗号の弱点を発見——ポスト量子暗号へ移行加速

**何が起きたか**

OpenAIとAnthropicは12月5日、両社のAIシステムが「インターネット通信を守る暗号の数学的弱点」を独立して発見したと共同声明を発表しました。同日、NSA（米国家安全保障局）も「暗号アップグレードの加速」を呼びかけ、AnthropicやOpenAI、Google、Apple、Microsoftを含む8社のテック大手がこれを支持する共同声明に署名しました。トランプ政権もコメントを発表しています（[Axios](https://www.axios.com/2026/12/05/openai-anthropic-odni-ai-encryption-fears)）。

**なぜ重要か**

現時点の暗号（RSAやECCなど）はすぐに危険というわけではありませんが、AIが「量子コンピュータ用の新世代暗号」でも理論的な攻撃経路を発見したという報告もあり（Anthropic発表・12/4）、業界全体がポスト量子暗号（PQC）への移行を2027年を目標に前倒しする方針を表明しました。

**具体的な動き**

- OpenAIとAnthropicは2027年中にシステムのPQC移行を完了する目標を発表
- 独立した暗号学者からは「直ちに脅威になる可能性は低い」という見解も
- NSAは各組織に対して暗号インフラの監査と移行計画の策定を推奨

---

## 2. Amazon初の自社オープンウェイトモデル「Ergo」——AWS re:Invent発

**何が起きたか**

AWSのre:Invent 2026（ラスベガス、12月1〜4日）で、Amazonは自社初の**オープンウェイト（重みを無償公開）AIモデル**「**Amazon Ergo**」を発表しました（[TechRadar](https://www.techradar.com/pro/aws-unveils-ergo-its-us-made-open-weight-ai-model-as-worries-over-global-crackdown-looms)、[IT Pro](https://www.itpro.com/artificial-intelligence/generative-ai/aws-unveils-amazon-ergo-a-new-open-weight-ai-model-for-agentic-coding-tasks)）。

**Ergoのスペック**

- 総パラメータ数：**1.1兆**（Mixture-of-Experts構造）
- アクティブパラメータ：**550億**（処理時に動く部分）
- 得意分野：コーディング・ナレッジワーク・エンタープライズ自動化
- 独自ベンチマーク（DeepSWE）：**74.2%**（Anthropic Opus 5.5の71.3%、OpenAI GPT-6 Astraの71.2%を上回ると主張）
- 入手方法：Hugging Faceから重みを無償ダウンロード可、Amazon Bedrock・SageMaker AI上でも利用可

**専用チップも同時発表**

新型推論チップ「**Trainium3SR**」も発表。Ergoを従来のTrainium3比で**約5倍高速**で動かせるとしています（AWS公称値）。

**なぜ重要か**

AWSはこれまで他社モデル（Claude、Llama、Mistralなど）をBedrock経由で提供する「場所貸し」戦略でした。自社大規模オープンウェイトモデルの公開は、MetaやMistral、DeepSeekと並ぶ「開放型AI」競争への本格参入を意味します。地政学的リスク（中国製モデルへの依存懸念）を背景に、「米国製オープンウェイト」という訴求も意図されているとみられます。

---

## 3. EU AI法、新たな禁止規定が12月2日に施行

**何が起きたか**

欧州のAI法（EU AI Act）が「デジタル・オムニバス」改訂で追加した2つの新たな禁止規定が**2026年12月2日**に発効しました（[Tech系各紙](https://letsdatascience.com/news/eu-ai-act-ban-on-nudification-apps-takes-effect-826ba60f)）。

**禁止された内容**

1. **AIによる非同意性的コンテンツの生成**（いわゆる「Nudification（脱衣加工）アプリ」を含む）
2. **児童性的虐待素材（CSAM）の生成・流通**

EU市場への提供・使用・販売がすべて禁止されます。違反した場合は**最大3,500万ユーロ（約56億円）または全世界年間売上の7%のいずれか高い方**の制裁金が科されます。

**これまでの経緯**

EU AI法の最初の8つの禁止事項は2025年2月から施行されており、今回の2項目は「Digital Omnibus」法改正で追加されたものです。高リスクAIシステム（Annex III）への義務適用は2027年12月2日まで猶予があります。

**なぜ重要か**

AI生成の性的コンテンツは「フェイクポルノ」として既に社会問題化しており、法的規制が明確化したことで、EU域内でサービス提供するAI企業はコンテンツフィルタリングの対応が急務になります。

---

## 4. Cognitionが累計20億ドル超調達——AIコーディングエージェントへの資本集中

**何が起きたか**

AIコーディングエージェント「Devin」で知られる**Cognition AI**が2026年第3四半期に総額**20億ドル超**（評価額**480億ドル**）の資金調達を完了し、AIエージェント企業として最大規模の一角を占めるまでに成長しました（[Bloomberg](https://www.bloomberg.com/news/articles/2025-09-08/cognition-ai-cinches-10-billion-valuation-with-new-funding)、各紙追加報道）。

**なぜ重要か**

- Devinは「自律的にソフトウェアを開発できる最初の実用的AIエンジニア」として注目され、企業の開発チームへの導入が加速
- SWE-2 Flash（無料試用版）の公開で開発者コミュニティの認知度が急上昇
- 480億ドルという評価額は、AI安全性への大規模投資を続けるAnthropicと同等水準に迫る

現在、AIコーディングエージェント市場ではGitHub Copilot（Microsoft）、Cursor、Claude Code（Anthropic）、Devin（Cognition）が激しく競合しています。

---

## 5. Anthropic、次世代モデルの事前学習を延期——「重みのセキュリティ」強化のため

**何が起きたか**

Anthropicは次世代主力モデルの**プレトレーニング（大規模事前学習）を少なくとも6週間延期**することを決定したと報じられています。理由は**モデルの重み（学習済みパラメータ）のセキュリティ向上とアライメント（価値整合）の強化**です（複数メディア報道）。

**なぜ重要か**

モデルの「重み」が漏洩すると、企業の知的財産が失われるだけでなく、安全対策なしで悪用されるリスクがあります。Nvidia Jensenへの中国スパイ疑惑やDeepSeekのモデル蒸留問題（前週報道）など、AIモデルの重み管理は業界全体のセキュリティ課題として浮上しています。

Anthropicが開発速度より安全性を優先した今回の決定は、同社の「AI安全性ファースト」という設立理念の体現ともいえます。

---

## まとめ：AIは「責任ある社会インフラ」としての試練期を迎えた

今週の5大トピックを俯瞰すると、共通のテーマが見えてきます。

| テーマ | 具体的な出来事 |
|--------|---------------|
| **セキュリティ** | AI発の暗号脆弱性発見・ポスト量子暗号移行 |
| **開放化** | Amazon Ergo 1.1兆パラメータ無償公開 |
| **規制** | EU AI Act新禁止規定施行 |
| **資本集中** | AIエージェント企業への大規模投資継続 |
| **自律規制** | Anthropicのモデル学習延期決定 |

AIは単なる「便利なツール」ではなく、暗号インフラ・法的規制・国家安全保障・資本市場のすべてに絡む「社会インフラ」として扱われる時代が始まっています。12月は、その現実がより鮮明になる月になりそうです。

---

*参考ソース:*
- [Axios: OpenAI/Anthropic/ODNI暗号声明](https://www.axios.com/2026/12/05/openai-anthropic-odni-ai-encryption-fears)
- [TechRadar: Amazon Ergo発表](https://www.techradar.com/pro/aws-unveils-ergo-its-us-made-open-weight-ai-model-as-worries-over-global-crackdown-looms)
- [IT Pro: Amazon Ergo詳細](https://www.itpro.com/artificial-intelligence/generative-ai/aws-unveils-amazon-ergo-a-new-open-weight-ai-model-for-agentic-coding-tasks)
- [GeekWire: Ergo・Trainium3SR](https://geekwire.com/2026/amazon-shifts-ai-strategy-with-new-open-weights-ergo-model-and-faster-trainium3sr-system)
- [Let's Data Science: EU AI Act nudification禁止](https://letsdatascience.com/news/eu-ai-act-ban-on-nudification-apps-takes-effect-826ba60f)
