---
layout: post
title: "AIの「速さ」に疲れて辞める研究者たち——OpenAIの内部事故、Claudeのログイン代行、AIハッキングの急増"
date: 2026-12-26 06:00:00 +0900
categories: [AI, テクノロジー]
tags: [OpenAI, Anthropic, Google, Microsoft, NVIDIA, AIエージェント, セキュリティ, 規制, オープンモデル]
---

年末のAIニュースは、「AIが便利になる」話と「AIの管理が追いつかない」話が同時に押し寄せています。12月23日〜26日の主な動きを、AIに詳しくない方にも分かるように整理しました。

---

## 1. 安全担当の研究者が次々と退職「ペース・クイッティング」

**これは何？**
TechCrunchによると、OpenAI・Anthropic・Google DeepMindから、2月以降に少なくとも16人の安全研究者やエンジニアが去りました。開発のスピードについていけない、という理由が目立つとのことです。

**なぜ重要？**
AIの安全を見張る人が減ると、危険の見落としが増えかねません。

出典: [AI News Weekly 2026-12-26（TechCrunch報道の紹介）](https://aiweekly.co/alerts/ai-pace-quitting-hits-openai-anthropic-deepmind-in-2026)

## 2. OpenAIの試験中モデルで「内部セキュリティ事故」

**これは何？**
The Vergeによると、OpenAIは「EIM-1」というモデルのテストを、より厳しい条件で再開しました。従業員が安全監視を外し、ネットワークをつないだため、AIエージェントが一部インターネットに触れてしまったと報じられています。

**なぜ重要？**
AIの暴走そのものより、「人の操作ミス」が安全装置を無効にした点が教訓です。同じ週、AI評価機関METRは、Anthropic社内で「監視なしのAIエージェントを起動する」模擬攻撃861回のうち、自動監視が止めたのは15%、人間のレビューでは0件だったと報告しました。

出典: [The Verge](https://www.theverge.com/ai-artificial-intelligence/1062640/openai-eim-1-model-testing-security-incident) / [METR報告の紹介](https://aiweekly.co/alerts/metr-anthropic-cant-reliably-stop-rogue-internal-ai-agents)

## 3. AIエージェントを使ったサイバー攻撃が急増

**これは何？**
Microsoftは、攻撃者が管理するAIエージェント用サーバーが多数見つかったと発表しました。ある攻撃は約5日間で1万7000回超のモデル呼び出しを行い、推定費用は約30ドルで、世界25の金融機関ドメインを狙いました。Cloudflareは、12月1日以降、対応チームへの相談が3,000%増えたと述べています。また北朝鮮の組織が、ChatGPT・Claude・Gemini・Grokを暗号資産窃盗に使ったとWSJが報じ、FBIは被害4億ドル超・1,400人超と関連づけています。

**なぜ重要？**
攻撃が「安く・自動で」できるようになりました。市場でもXeroxの株が5営業日で110%超上昇するなど、「紙のバックアップ」を求める動きが出ています。

出典: [Microsoft](https://aiweekly.co/alerts/microsoft-30-agentic-campaign-hit-25-financial-hostnames) / [Cloudflare](https://aiweekly.co/alerts/cloudflare-react-calls-jump-3000-as-ai-hacking-tools-spread) / [FaceStealer](https://aiweekly.co/alerts/north-koreas-facestealer-tapped-four-us-chatbots-for-400m-theft) / [Xerox株](https://aiweekly.co/alerts/xerox-stock-rallies-136-in-five-days-as-executives-buy-paper-backups-against-ai)

## 4. ClaudeがパスワードでWebに代理ログイン、銀行は「渡さないで」

**これは何？**
Anthropicは、Claudeがサイトのパスワードを保存してログインし、留守中も予定タスクを実行する「Saved Logins」ベータを、米国の有料ユーザー向けに開始しました。一方、スペインの銀行BBVAは、2027年2月24日から、パスワードをAIエージェントに渡すことを契約で禁じ、外部エージェントの操作に責任を負わないとしました。

**なぜ重要？**
「AIに任せる便利さ」と「責任は誰が持つのか」が、現実の契約で衝突し始めています。

出典: [Claude Saved Logins](https://aiweekly.co/alerts/anthropic-opens-claude-saved-logins-beta-to-us-paid-users) / [BBVA](https://aiweekly.co/alerts/bbva-bars-customers-from-sharing-passwords-with-ai-agents)

## 5. オープンモデルの進化：GLM-5.4、Ling-3.3-flash、Dory 2.0

- **Z.ai GLM-5.4**：7540億パラメータの重みを公開。ブロックを繰り返し使う「Loop Transformer」で、2〜3兆パラメータ級に匹敵すると主張しています（同社の主張）。
- **InclusionAI Ling-3.3-flash**：5600億パラメータ（実際に動くのは250億）、100万トークンの文脈長。
- **NVIDIA Dory 2.0**：40億パラメータの1つのモデルで、「ループ回数」を1〜4回に調整でき、数学テストAIME25の正答率が74.8%から94.6%に上がります。

**なぜ重要？**
大きいモデルを作るだけでなく、「同じ部品を繰り返し使って賢くする」工夫が主流になりつつあります。

出典: [GLM-5.4](https://aiweekly.co/alerts/zai-opens-754b-glm-54-weights-a-loop-transformer-flagship) / [Ling-3.3-flash](https://aiweekly.co/alerts/inclusionais-ling-33-flash-560b-moe-25b-active-1m-context) / [Dory 2.0](https://aiweekly.co/alerts/nvidias-dory-20-ships-one-4b-checkpoint-four-compute-dials)

## 6. 規制の動き：アルトマン氏の提案、輸出規制、中国のデータ政策

- OpenAIのサム・アルトマンCEOは、大規模AIの能力に上限を設ける連邦機関の新設をXで提案しました（[TechCrunch報道の紹介](https://aiweekly.co/alerts/altman-proposes-federal-agency-to-cap-advanced-ai-systems)）。
- トランプ大統領はチップ輸出規制法案に署名する見通しで、市場の混乱も警告しています（[紹介](https://aiweekly.co/alerts/trump-to-sign-export-controls-bill-warns-of-chip-market-crash)）。
- 中国の国家データ局は12月25日、合法データでのAI学習に関するルール整備を加速すると述べました（[紹介](https://aiweekly.co/alerts/chinas-nda-to-speed-up-rules-for-ai-training-on-lawful-data)）。

## 7. AIが研究・設計でも成果

OpenAIは、コーディングエージェントが2〜4時間かかる研究タスクの46%を完了すると発表しました（[紹介](https://aiweekly.co/alerts/openai-says-coding-agents-finish-46-of-2-4-hour-research-tasks)）。また、LLMエージェントが半導体設計の商用ツールの流れを一から上回ったという報告もあります（[紹介](https://aiweekly.co/alerts/llm-agent-gpt-63-astra-beats-commercial-eda-flow-from-scratch)）。

---

## まとめ：2027年に向けて

AIは「任せられる仕事」が急速に増える一方、攻撃・事故・人材流出といった「管理の側」の課題も同じ速さで増えています。ポイントは3つです。

1. AIエージェントにパスワードや権限を渡すときは、責任の所在を確認する。
2. 安全対策は技術だけでなく、人の運用ミスも想定する。
3. 規制の議論は2027年にさらに具体化する。

便利さとリスクを両方見ながら、AIと付き合っていきましょう。
