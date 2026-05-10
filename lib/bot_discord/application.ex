defmodule BotDiscord.Application do
  @moduledoc false
  use Application

  @impl true
  def start(_type, _args) do
    children = [
      # Inicia o módulo de persistência JSON
      BotDiscord.Store,
      # Inicia o bot do Discord
      BotDiscord.Consumer
    ]

    opts = [strategy: :one_for_one, name: BotDiscord.Supervisor]
    Supervisor.start_link(children, opts)
  end
end
