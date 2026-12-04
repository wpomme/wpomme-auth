## Wpomme Auth
- 自習用の認証基盤を作成してみる

### 作成物
1. ログイン機能
    - POST /api/v1/loginにアクセスする
2. 認可機能
    - GET /api/v1/meにアクセスする
        - cookieの値だけで、該当のユーザーの情報がわかる
3. アカウント登録機能
    1. PUT /api/v1/pre-registerにアクセスする
    2. メールに届いた認証番号を元に、PUT /api/v1/registerにアクセスする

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

### 開発用
- `rake -T`を確認すること

#### mailpit
```bash
# mailpitはstarttlsを使って起動させる
# ローカルに作成した自己署名証明書を指定する
mailpit --smtp-tls-cert /path/to/cert.pem --smtp-tls-key /path/to/key.pem

# Web UIにアクセス
http://localhost:8025

# maiplitを使って開発用メールを送信してみる
mailpit sendmail < mail/example.txt

# Rubyから開発用のメールを送信する
bundle console
Wpomme::Controller::Mail.send
```

### メモ
- 作成したcookieについて
    - `rake login_success`で確認可能
    - HTTPヘッダーにset-cookieが追加されていることを確認できる
    - httponly属性は有効、secure属性は無効(HTTPによる開発のため)

- セッションのデータフロー
    1. ユーザーがログインに成功する
    2. セッションデータを作成する
    3. DBにセッションレコードを保存する
        a. session_id, token_digest, user_idなどを保存
    4. セッションIDをCookieを設定し、クライアントに渡す

