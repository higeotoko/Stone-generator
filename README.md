# Stone-generator

Roblox ゲーム。コードは Git で管理し、[Rojo](https://rojo.space/) で Roblox Studio に同期する。

## 手元の準備（初回だけ）

1. [Roblox Studio](https://create.roblox.com/) をインストール
2. [Rokit](https://github.com/rojo-rbx/rokit) をインストール
3. このリポジトリで次を実行（`rokit.toml` に書いたツールが全部入る）

   ```bash
   rokit install
   ```

4. Studio に Rojo プラグインを入れる

   ```bash
   rojo plugin install
   ```

## 開発の流れ

```bash
rojo serve
```

Studio で新しい Baseplate を開き、Rojo プラグインの **Connect** を押すと `src/` の中身がリアルタイムで反映される。

## フォルダ構成

| パス | Studio 上の場所 | 用途 |
| --- | --- | --- |
| `src/server` | ServerScriptService.Server | サーバーだけで動くコード |
| `src/client` | StarterPlayerScripts.Client | 各プレイヤーの端末で動くコード |
| `src/shared` | ReplicatedStorage.Shared | 両方から使う設定やモジュール |

ファイル名の `.server.luau` は Script、`.client.luau` は LocalScript、ただの `.luau` は ModuleScript になる。

## チェック

```bash
selene src     # 静的解析（バグっぽい書き方を検出）
stylua src     # 自動整形
```
