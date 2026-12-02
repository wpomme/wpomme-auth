## Wpomme Auth
- 自習用の認証基板を作成してみる

### 作成したもの
1. ログイン機能
    - POST /api/v1/loginにアクセスする
2. セッションベースのユーザー管理機能
    - `rake e2e:login_success`から確認可能
        - HTTPヘッダーにset-cookieが追加されていることを確認できる
            - httponlyz属性は有効、secure属性は無効(HTTPによる開発のため)
    - セッションのデータフロー
        1. ユーザーがログインに成功する
        2. セッションデータを作成する
        3. DBにセッションレコードを保存する
            a. session_id, token_digest, user_idなどを保存
        4. セッションIDをCookieを設定し、クライアントに渡す

#### TODO
- pumaにホットリロードを導入する
    - 参考資料(rodaのREADME)
    - https://github.com/jeremyevans/roda/blob/master/README.rdoc#code-reloading

- database => schema, seed, migrationに分割する
    - railsに合わせて/db/schema.rb, /db/seeds.rb, /db/migrate/にする
        - migrate/以下は1_...の形にする

- API設計: 最小限のAPIだけ作成する
    - Base: /api/v1/
        - [x] POST /login
        - POST /logout (Use Sessions)
        - POST /signup (Use Email)
        - POST /password/update
        - GET  /me or /users/[ID]/profile (Authorization)

### 参考資料
- Rack::Session README
    - RodaのセッションはRackのセッションがベースとなっており、こちらのドキュメントの方が実際の実装に適っている
    - https://github.com/rack/rack-session
- Roda::RodaPlugins::Sessions
    - https://roda.jeremyevans.net/rdoc/classes/Roda/RodaPlugins/Sessions.html
- rodaのドキュメンにリンクされていた資料: Example: Adding authentication
    - https://github.com/badosu/Yogurt/wiki/Example:-Adding-authentication
- HTTP Cookie の使用
    - https://developer.mozilla.org/ja/docs/Web/HTTP/Guides/Cookies
- 実践的なセキュリティ実装ガイド
    - https://developer.mozilla.org/ja/docs/Web/Security/Practical_implementation_guides
        - 他に何を作成するかの指針にする
        - TLSの設定はやっておきたい

### 残タスク
- ログアウト機能 /logout
- アカウント登録機能 /signup
- パスワード変更機能 /password/update
- ログイン機能 /login
    - 入力値チェック: パスワードポリシー
        - ジョーアカウントの禁止
        - パスワード辞書
- APIドキュメント作成

### 今後やること
- メール関連
    - アカウント登録・パスワード再発行の際に必要
    - 検証用のメールサーバーはmailpitを使う
    - パスワード再発行機能

- Authorizationクラスの作成
    - リソースへのアクセス権限への制御

### 開発用
- mailpit
```bash
# 起動と停止
brew services start mailpit
brew services stop mailpit
```
