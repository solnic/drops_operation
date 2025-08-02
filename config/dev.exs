import Config

# Configure the test repository for examples in dev environment
config :drops_operation, Drops.TestRepo,
  adapter: Ecto.Adapters.SQLite3,
  database: ":memory:",
  pool: Ecto.Adapters.SQL.Sandbox,
  pool_size: 10,
  queue_target: 5000,
  queue_interval: 1000,
  log: false

# Configure Ecto repos
config :drops_operation, :ecto_repos, [Drops.TestRepo]
