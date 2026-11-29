# コンソールにログインする
bundle console

# DBに接続する
db = Wpomme::Database.db

# SELECT * FROM users;
db[:users]

# データを挿入
db[:users].insert(
  email_address: 'example@gmail.com',
  account_name: 'taro',
  password: 'HASHED'
)
