# fa0311/workspace — エージェント向けガイド

fa0311（ふぁ）の個人開発リポジトリを、カテゴリ別の git submodule としてまとめたワークスペースです。返答は日本語で行います。
このファイルは特定の AI サービスやツールに依存しない共通ガイドです。ツールごとの設定ファイル（`CLAUDE.md` など）はこのファイルを参照するだけにします。

## 構成

- 各プロジェクトは submodule で、使用中のコミットに固定されています。clone 直後は detached HEAD なので、作業前にデフォルトブランチに切り替えて pull してからブランチを切ります。
- 変更は各 submodule のリポジトリで行い、そこに PR を出します。このリポジトリ自体には submodule の追加・整理と、ドキュメントだけをコミットします。
- 対象リポジトリの一覧は `.gitmodules` が正です。下の表は概要です。

### 別の場所で開発しているもの

- `twitter-workspace/`：X (Twitter) 関連一式。独自の `CLAUDE.md` / `HANDOVER.md` / `REFERENCE.md` を持つ別ワークスペースで、別のセッションで開発しています。
- `server-workspace/better-tokuly/`：別のセッションで活発に開発しています。

この2つは、このワークスペースからは触らず、状態確認の対象にも含めません。

`apps-workspace/DMMGamePlayerFastLauncher` も別で対応しているので、状態確認の対象に含めません。

### apps-workspace/

| ディレクトリ | 言語 | 概要 |
|---|---|---|
| DMMGamePlayerFastLauncher | Python | DMM GAME PLAYER のゲームを高速に起動するランチャー。Windows のほか、Linux デスクトップと Docker でも動く（別で対応） |
| vrc_manager | Dart (Flutter) | 非公式 VRChat モバイルアプリ |
| nissay_401k_app | Dart (Flutter) | 日本生命の確定拠出年金のサードパーティアプリ |
| calendar | TypeScript | zunoser のイベントカレンダー。イベントの登録は issue で届く |
| active-user-role | Python | 直近14日に発言したユーザーへアクティブロールを付ける Discord bot（zunoser） |

### devtools-workspace/

| ディレクトリ | 言語 | 概要 |
|---|---|---|
| flutter_cspell | Dart | Flutter / Dart / pub.dev 用の CSpell 辞書。daily ワークフローが辞書を生成して main にコミットする |
| dart_cspell_cli | Dart | Dart のソースから単語を抽出する CLI（flutter_cspell が使用） |
| dart-pub-info | TypeScript | pubspec.yaml のパッケージ情報をホバー表示する VS Code 拡張 |
| windows_pathlib | Python | Windows でのパス操作のベストプラクティス |
| zenn-icons | Python | Zenn のトピックのクローラー |
| typescript-design-skill | - | 高品質な TypeScript を書かせるためのエージェント向けスキル |

### server-workspace/

| ディレクトリ | 言語 | 概要 |
|---|---|---|
| github-archiver | TypeScript | GitHub リポジトリをミラー clone でアーカイブする CLI |
| hentai-downloader | TypeScript | ギャラリーのダウンロード CLI |
| file-transfer-system | Go | gRPC によるファイル転送 |
| tunnel-portal | TypeScript | wg-easy ベースのセルフホスト版トンネル |
| ovpnmux | Go | `.ovpn` ごとに OpenVPN トンネルを張り、HTTP CONNECT プロキシの認証ユーザー名で出口を選ぶ |
| geoblock-api | Go | 国別にリクエストを拒否する Traefik ミドルウェアプラグイン |
| simple-cert-generater | Shell | 自己署名の TLS 証明書を生成する init コンテナ |
| cloudflare-error-page-docker | Python | Cloudflare 風のエラーページを返す Flask サーバー |
| docker-compose-map | Python | Docker Compose の構成を Mermaid で描く |
| docker-compose-formatter | JavaScript | docker compose ファイルの整形・並べ替え |
| docker-dtv-aio-server | Dockerfile | 日本のデジタルテレビの受信・録画・配信オールインワン（中に他者のリポジトリを submodule で含む） |
| wa7600-dtcp | Python | HUMAX WA-7600 の DTCP-IP 配信を pydtcpip で受信・復号する調査メモ |
| Mirakurun | TypeScript | チューナー API サーバー（fork） |
| mediamtx-viewer | TypeScript | MediaMTX の配信を WebRTC / HLS / MoQ で見る単一ページ |
| DeepNextcloud | Python | Nextcloud の画像を DeepDanbooru でタグ付け |
| cocoro-plus | Python | COCORO AIR & WASH の Home Assistant 統合（HACS） |
| madori-snap | TypeScript | Home Assistant の状態を間取り図の画像にする API |
| close-claw | TypeScript | Claude Code を Discord のスラッシュコマンドで使う bot |
| discord-voice-status-summary | TypeScript | 通話内容を要約してボイスチャンネルのステータスに反映する Discord bot |
| house-manager-discord | TypeScript | 家の入居申請・玄関などを管理する Discord bot |
| simple-mcsrvstat-discord | TypeScript | Minecraft サーバーの状態を Discord に通知 |
| vrchat-status-bot | TypeScript | VRChat のアクティブ状態を Discord に通知（zunoser） |
| return-line-notify | Python | LINE WORKS への通知 |
| crypto-rate-line-notify | TypeScript | ビットコインの急変動を LINE に通知 |

## 状態確認（issue・PR・Actions）

「直近の issue や PR、Actions を確認して」と頼まれたときの対象は、このリポジトリと `.gitmodules` に載っている submodule だけです。owner の全リポジトリではありません。

- 対象一覧：`grep url .gitmodules` に fa0311/workspace を足し、twitter-workspace・better-tokuly・DMMGamePlayerFastLauncher を除く。
- submodule の中にある他者のリポジトリ（docker-dtv-aio-server 配下など）は対象外。
- Actions は、ワークフローとブランチごとに最新の実行だけを見ます。すでに成功に戻っているものは報告しません。
- 利用者から届いた不具合報告は優先度を上げて先に報告します。

## スキル

`skills/<名前>/SKILL.md` に、繰り返し使う手順を Agent Skills 形式で置いています。ツールがスキルを自動で読み込まない場合も、該当する作業の前にこのファイルを読んでください。`.claude/skills` は `skills/` へのシンボリックリンクです。

- `workspace-status`：issue・PR・Actions の状態確認。一覧は `skills/workspace-status/status.sh` で集められます。
- `pr-screenshots`：PR の説明やコメントに画像を貼る。アップロードは `skills/pr-screenshots/upload.sh` でできます。

スキルはこのワークスペースで自由に追加・更新してかまいません。特定のサービスに依存しない書き方にし、手順をスクリプトにできるものはスキルと同じディレクトリに置きます。

## 作業ルール

- fa0311 と zunoser のリポジトリへの PR は、確認を取らずに出してかまいません。状態確認で見つかった、直せる問題（CI の失敗、CI が落ちている dependabot PR など）は、報告だけで終わらせず修正の PR まで出します。
- 変更は PR で出し、マージはユーザーが明示的に OK（LGTM など）を出してからにします。CI が実行中なら、通るのを待ってからマージします。
- 例外として Dependabot の PR は、テストがしっかりあるリポジトリで CI が通っていれば、確認を取らずにマージしてかまいません。テストがない、または lint・型チェックだけのリポジトリでは慎重に扱い、ローカルで動作を確かめるか、ユーザーに確認してからにします。
- PR の説明と報告では、観察した事実・そこからの推測・未確認のことを分けて書きます。原因が確定していないものは「不明」と書きます。
- 既存のコードスタイルに合わせ、レビューしやすい最小限の差分にします。読みにくい防御的なコードより、単純な仕組みを選びます。
- このリポジトリは公開されています。個人情報、トークン、内部の URL などを書かないでください。
- このワークスペースでは、AI 向けドキュメント（このファイル、`docs/`、`skills/` など）を作成・更新して push してかまいません。その際は特定のサービスに依存しない書き方にします。

## 環境のメモ

- コミットは GPG 署名されます（`commit.gpgsign` と `gpg.program` は設定済み）。
- `gh` のトークンには `read:org` スコープがありません。`gh pr edit` などの GraphQL 経由のコマンドは失敗するので、PR の説明は `gh api -X PATCH repos/<owner>/<repo>/pulls/<n> -F body=@<file>` で更新します。
- シェルは zsh です。クォートしていない glob がマッチしないとコマンド全体がエラーになります。
