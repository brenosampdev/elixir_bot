defmodule MeuBot.Consumer do
  @moduledoc """
  Recebe os eventos do Discord e decide qual comando responde a cada mensagem.
  """

  use Nostrum.Consumer

  alias MeuBot.Commands
  alias Nostrum.Api.Message

  # Mensagens enviadas por bots (inclusive por este) são ignoradas.
  def handle_event({:MESSAGE_CREATE, %{author: %{bot: true}}, _ws_state}), do: :ignore

  def handle_event({:MESSAGE_CREATE, msg, _ws_state}) do
    msg.content
    |> String.split()
    |> dispatch(msg)
    |> reply(msg)
  end

  # Despacho dos comandos: cada cláusula casa com a lista de palavras da mensagem.
  defp dispatch(["!ajuda"], _msg) do
    Commands.ajuda()
  end

  defp dispatch(["!tempo" | _args], _msg) do
    Commands.tempo()
  end

  defp dispatch(["!pokemon" | args], _msg) do
    Commands.pokemon(args)
  end

  defp dispatch(["!conv" | args], _msg) do
    Commands.conv(args)
  end

  defp dispatch(["!fato" | _args], _msg) do
    Commands.fato()
  end

  defp dispatch(["!lembrar" | args], msg) do
    Commands.lembrar(msg.author.id, args)
  end

  defp dispatch(["!lembretes" | _args], msg) do
    Commands.lembretes(msg.author.id)
  end

  defp dispatch(_words, _msg) do
    :ignore
  end

  defp reply(:ignore, msg) do
    case String.starts_with?(msg.content, "!") do
      true -> Message.create(msg.channel_id, Commands.not_found())
      false -> :ignore
    end
  end

  defp reply(text, msg) do
    Message.create(msg.channel_id, text)
  end
end
