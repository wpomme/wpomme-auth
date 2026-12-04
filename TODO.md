## TODO
- pumaにホットリロードを導入する
    - 参考資料(rodaのREADME)
    - https://github.com/jeremyevans/roda/blob/master/README.rdoc#code-reloading

- database => schema, seed, migrationに分割する
    - railsに合わせて/db/schema.rb, /db/seeds.rb, /db/migrate/にする
        - migrate/以下は1_...の形にする

- API設計: 最小限のAPIだけ作成する
    - Base: /api/v1/
        - POST /logout
        - POST /signup (Use Email)
            - /pre-register (仮登録)
            - /verify (本登録)
        - POST /password/update
        - [x] POST /login
        - [x] GET /me

- ログイン機能の詳細作成
    - 入力値チェック: パスワードポリシー
        - ジョーアカウントの禁止
        - パスワード辞書

- APIドキュメント作成

### TODOのためにやること
- 検証用のメールサーバーはmailpitを使う
    - アカウント登録・パスワード再発行の際に必要
- パスワード再発行機能の作成
    - POST /password/updateとは別？
