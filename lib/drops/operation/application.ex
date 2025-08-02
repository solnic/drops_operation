defmodule Drops.Operation.Application do
  @moduledoc false

  use Application

  alias Drops.Operation.Config

  @impl true
  def start(_type, _opts) do
    config = Config.validate!()
    :ok = Config.persist(config)

    children = []

    opts = [strategy: :one_for_one, name: Drops.Operation.Supervisor]
    Supervisor.start_link(children, opts)
  end
end
