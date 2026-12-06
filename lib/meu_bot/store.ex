defmodule MeuBot.Store do
  @moduledoc """
  GenServer que guarda os lembretes de cada usuário.
  Carrega o arquivo JSON ao iniciar e regrava o arquivo a cada novo lembrete.
  """

  use GenServer

  @path "dados/lembretes.json"

  def start_link(_opts) do
    GenServer.start_link(__MODULE__, :ok, name: __MODULE__)
  end

  def add(user_id, text) do
    GenServer.call(__MODULE__, {:add, to_string(user_id), text})
  end

  def list(user_id) do
    GenServer.call(__MODULE__, {:list, to_string(user_id)})
  end

  @impl true
  def init(:ok) do
    {:ok, load()}
  end

  @impl true
  def handle_call({:add, user_id, text}, _from, state) do
    reminders = Map.get(state, user_id, []) ++ [text]
    new_state = Map.put(state, user_id, reminders)
    save(new_state)
    {:reply, :ok, new_state}
  end

  def handle_call({:list, user_id}, _from, state) do
    {:reply, Map.get(state, user_id, []), state}
  end

  defp load do
    with {:ok, content} <- File.read(@path),
         {:ok, data} <- Jason.decode(content) do
      data
    else
      _error -> %{}
    end
  end

  defp save(state) do
    File.mkdir_p!(Path.dirname(@path))
    File.write!(@path, Jason.encode!(state, pretty: true))
  end
end
