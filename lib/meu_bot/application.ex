defmodule MeuBot.Application do
  @moduledoc """
  Ponto de entrada da aplicação: monta a árvore de supervisão do bot.
  """

  use Application

  @impl true
  def start(_type, _args) do
    children = [
      MeuBot.Store,
      MeuBot.Consumer
    ]

    opts = [strategy: :one_for_one, name: MeuBot.Supervisor]
    Supervisor.start_link(children, opts)
  end
end
