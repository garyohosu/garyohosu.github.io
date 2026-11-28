---
title: "数学の未解決問題をAIが証明・Nvidia輸出規制強化・OpenAI利用枠統合——2026年11月最終週のAIトレンド"
date: 2026-11-28 06:00:00 +0900
categories: [AI, News]
tags: [Google, Cogentic, Nvidia, OpenAI, ChatGPT, Codex, "Bank of England", "New York"]
image:
  path: /assets/img/ai-news-manga-2026-11-28.png
  alt: "AI最新ニュース 2026年11月28日"
---

AIの世界では、数学の難問をAIが次々と証明し、半導体の輸出規制が強化され、AIサービスの料金体系が変わろうとしています。今週も、技術・政策・ビジネスの三方向からAI業界が揺れ動きました。

---

## 1. GoogleのCogentic——AIが「未解決の数学問題」5件を証明

**何が起きたか？**

Google Researchが発表したマルチエージェントシステム「Cogentic（コジェンティック）」が、オンライン学習・オークション理論・メカニズムデザインの分野で、これまで未解決だった数学定理を5件証明したと報告しました。

**どんな仕組み？**

Cogenticは複数のAIエージェントを並列で動かし、一方が「証明を試みる」、別の一方が「その証明に穴がないか検証する」という役割分担をします。さらに全体を監視する「監督エージェント」が誤りを検知してフィードバックをかける、まるで学術チームのような自律的な協調作業を行います。1問あたり数百回のGeminiモデル呼び出しで成立するとのこと。

**なぜ重要か？**

数学の定理証明はAIにとって長年の難題でした。「正しいかどうか誰もわからない」問題を、機械が独力で解くという前例が生まれつつあります。ただし、今回の証明はLeanなどの数学的証明支援系で機械検証されたわけではないため、今後の独立検証が求められます。

> 参考: [Cogentic: Multi-Agent Orchestration for Automated Proof Discovery](https://deeplearn.org/arxiv/836084/cogentic:-multi-agent-orchestration-for-automated-proof-discovery)

---

## 2. Nvidia輸出規制が東南アジアに拡大——「迂回ルート」封鎖へ

**何が起きたか？**

米国商務省（BIS）は11月16日、インドネシア・マレーシア・シンガポール・タイ・ブラジルへの高性能AIチップ輸出に新たなライセンス取得義務を課す暫定最終規則を発表しました。

**背景は？**

中国企業が米国の対中チップ輸出規制を回避するため、東南アジアのデータセンターを経由してNvidiaのGPUに遠隔アクセスするルートを使っていることへの対策です。シンガポール拠点のデータセンター企業「Megaspeed」に絡む疑惑が発端となっており、Nvidia CEO Jensen Huang氏の辞任とも時期が重なっています（Huang氏に関わる疑惑は調査中）。

**業界への影響は？**

東南アジア全域でデータセンター向けのAIチップ購入に米政府の承認が必要となり、地域のAIインフラ整備が大幅に遅れる可能性があります。Nvidia株は過去1ヶ月で25%超下落しています。

> 参考: [US moves to block China's remote access to AI chips](https://aljazeera.com/economy/2026/11/17/us-moves-to-block-chinas-remote-access-to-ai-chips-amid-nvidia-scandal)

---

## 3. OpenAI、12月からChatGPTとCodexの利用枠を統合

**何が起きたか？**

OpenAIは2026年12月から、ChatGPTとCodexの利用制限をPlus・Pro・Businessプランで一本化すると発表しました。これまで別々にカウントされていた使用量が「共通プール」として管理されます。

**誰が影響を受ける？**

Plus・Pro・Businessプランの加入者が対象。Free・Go・Enterprise・Eduは今回の変更対象外です。また、通常の短い対話（Instant chat）は共通プールの対象外となります。

**ユーザーへの懸念は？**

「長時間のリサーチタスクにCodexを使ったら、あとからChatGPTで質問できる回数が減る」という心配の声も上がっています。OpenAIは「大多数のユーザーには影響ない」と説明していますが、具体的な数値制限はまだ公開されていません。

> 参考: [ChatGPT and Codex Will Share Usage Limits in December](https://www.techrepublic.com/article/news-chatgpt-codex-shared-usage-limits/)

---

## 4. イングランド銀行が警告——ハイパースケーラーへのAI依存は「$4兆リスク」

**何が起きたか？**

イングランド銀行（Bank of England）が、金融機関のAIシステムに対する「ハイパースケーラー（大手クラウドIT企業）」への集中リスクを$4兆（約600兆円）規模と試算し、金融システム全体の安定性に対する懸念を示しました。

**わかりやすく言うと？**

世界中の銀行・保険会社がAIを使うとき、その多くはAWS・Azure・Google Cloudなど数社のプラットフォームに依存しています。もし1社でも大規模障害や制裁を受けた場合、世界金融へのドミノ崩壊が起こりうる、という警告です。AIが金融インフラに深く組み込まれるほど、その「単一障害点リスク」は増大します。

---

## 5. ニューヨーク州がAI搭載おもちゃを法律で禁止

**何が起きたか？**

ニューヨーク州のホーカル知事が「AI機能を持つ玩具の販売禁止法」に署名しました。子どもに有害なコンテンツを生成・提供するAIおもちゃの普及を防ぐ目的とされています。

**背景は？**

AI搭載のキャラクタートイが、子どもに不適切な会話や誘導行動を起こした事例が各国で報告されており、規制が急速に進んでいます。ニューヨーク州は米国でも先行した規制実施州として今後の基準になる可能性があります。

---

## まとめ——AIが「知識・インフラ・法律」をすべて再編している週

今週を振り返ると、AIは単なる「ツール」の枠を超え、数学的証明（知識）、半導体サプライチェーン（インフラ）、金融システム（リスク）、子どもの玩具（法律）という全方位で社会を再構築していることがわかります。

Cogenticの数学証明は「AIが人類の知的フロンティアに踏み込んだ」象徴的な出来事。一方でNvidiaの輸出規制強化は「AIを動かすハードウェアの地政学」が最重要課題であることを再確認させます。

AI技術の進化を楽しみながら、その「社会コスト」と「リスク管理」にも目を向けることが、2026年末の私たちに求められています。

---

*Sources:*
- [The Neuron AI Digest - November 26, 2026](https://www.theneuron.ai/digest/everything-that-happened-in-ai-today-november-26-2026/)
- [Cogentic: Multi-Agent Orchestration for Automated Proof Discovery](https://deeplearn.org/arxiv/836084/cogentic:-multi-agent-orchestration-for-automated-proof-discovery)
- [US moves to block China's remote access to AI chips (Al Jazeera)](https://aljazeera.com/economy/2026/11/17/us-moves-to-block-chinas-remote-access-to-ai-chips-amid-nvidia-scandal)
- [US moves to stop chip diversion through Southeast Asia and Brazil](https://w.media/us-moves-to-stop-chip-diversion-through-southeast-asia-and-brazil/)
- [ChatGPT and Codex Will Share Usage Limits in December (TechRepublic)](https://www.techrepublic.com/article/news-chatgpt-codex-shared-usage-limits/)
- [AI News This Week: Nov. 27, 2026 (Newegg Insider)](https://newegg.com/insider/ai-news-this-week-november-23-27-2026)
