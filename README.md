## Wpomme Auth
- 自習用の認証基板を作成してみる

#### TODO
- rodaにホットリロードを導入する
- Sessionのデータの流れ
    1. /loginに成功
    2. セッションデータを作成: Controller::Session.create(user_id)
    3. DBにセッションレコードを保存、session_id, user_id, token, expires_atなどを保存
    4. roda側でsession['session_id'] = session_idとし、クライアント側にCookieを設定

- API設計: 最小限のAPIだけ作成する
    - Base: /api/v1/
        - POST /login
        - POST /signup (Use Email)
        - POST /logout (Use Sessions)
        - POST /password/update
        - GET  /me or /users/[ID]/profile (Authorization)

### 参考資料
- rodaのドキュメントのあたりにリンクされていたもの
    - https://github.com/badosu/Yogurt/wiki/Example:-Adding-authentication

### 残タスク
- ログイン機能 /login
    - 成功の場合は、Sessionsテーブルにセッション情報を書き込む
        - ユーザーにcookieの情報を返すかも
    - 失敗の場合は、エラーメッセージも送出する

- アカウント登録機能 /signup
- ログアウト機能 /login
- パスワード変更機能 /password/update
- Web API
- 入力値チェック: パスワードポリシー
    - ジョーアカウントの禁止
    - パスワード辞書

### 今後やること
- セッション関連
    - 現在ログインしているユーザーの管理機能
        - 自動ログイン・セッション管理の周りでSessionなど新しいテーブルが必要
            - Session => トークンや、ユーザーのデバイス情報、ネットワークの詳細情報など

- メール関連
    - アカウント登録・パスワード再発行の際に必要
    - 検証用のメールサーバーはmailpitを使う
    - パスワード再発行機能

- Authorizationクラスの作成
    - リソースへのアクセス権限への制御
