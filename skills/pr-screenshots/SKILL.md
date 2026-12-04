---
name: pr-screenshots
description: GitHub の PR の説明やコメントにスクリーンショットなどの画像を貼る。画面を変える PR を出すとき、「PR にスクショを貼って」と頼まれたときに使う。
---

# PR に画像を貼る

## 方針

- 画面（GUI・Web・出力の見た目）を変える PR には、変更後のスクリーンショットを付けます。変更前と比べる意味があるときは、変更前も付けます。
- 画像は `gh` の `--attach` で GitHub にアップロードします（`https://github.com/user-attachments/assets/...` の URL になります）。
- **画像を置くためのブランチやファイルをリポジトリに作りません。**
- このリポジトリも対象のリポジトリも公開されています。貼る前に画像を見て、個人情報・トークン・アカウント名・内部の URL が写っていないことを確かめます。

## 手順

`gh` 2.106 以降が必要です（`gh pr comment --help` に `--attach` があること）。

### PR を新しく作るとき

本文に相対パスで書いておき、同じファイルを `--attach` に渡します。本文の参照がアップロード先の URL に書き換わります。

```sh
gh pr create --title "..." --body-file body.md --attach ./after.png
```

`body.md` の中身：`![変更後の画面](./after.png)`。相対パスは `body.md` のあるディレクトリから解決されます。

### すでにある PR の説明に足すとき

`gh pr edit <n> --attach ...` が使えればそれで済みます。ただしこのワークスペースの `gh` のトークンには `read:org` スコープがなく、`gh pr edit` は失敗します（`AGENTS.md` の「環境のメモ」）。その場合は次のようにします。

1. 画像をアップロードして、Markdown の行を得る。

   ```sh
   skills/pr-screenshots/upload.sh <owner>/<repo> <PR番号> './after.png#変更後の画面' ./before.png
   ```

   ファイルごとに `![代替テキスト](https://github.com/user-attachments/assets/...)` が 1 行ずつ出ます。`#` の後ろが代替テキストで、省くとファイル名になります。

   このスクリプトは PR に一時的なコメントを投稿し、URL を読んでからコメントを消します。コメントを消しても画像は残ります。

2. 出てきた行を PR の本文に入れ、本文を更新する。

   ```sh
   gh api -X PATCH repos/<owner>/<repo>/pulls/<PR番号> -F body=@body.md
   ```

### コメントに貼るとき

```sh
gh pr comment <PR番号> -R <owner>/<repo> --body "..." --attach './after.png#変更後の画面'
```

## 確認

更新したあと、本文に URL が入っていることと、画像が取得できることを確かめます。

```sh
gh api repos/<owner>/<repo>/pulls/<PR番号> -q .body | grep user-attachments
curl -sL -o /dev/null -w '%{http_code} %{content_type}\n' <画像の URL>
```
