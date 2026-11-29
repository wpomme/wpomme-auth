# コンソールにログインする
bundle console

# DBに接続する
db = Wpomme::Database.db

# SELECT * FROM users;
db[:users]

# データを挿入
db[:users].insert(
  user_id: '001',
  email_address: 'example@gmail.com',
  account_name: 'taro',
  password: 'HASHED'
)
