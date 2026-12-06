defmodule MeuBot.Commands.Lembretes do
  @moduledoc """
  Comando `!lembretes` mostra os lembretes do usuário que enviou a mensagem.
  """

  alias MeuBot.Store

  def run(user_id) do
    user_id
    |> Store.list()
    |> format()
  end

  defp format([]) do
    "Você ainda não tem lembretes. Utilize `!lembrar <texto>` para guardar um."
  end

  defp format(reminders) do
    """
    **Seus lembretes**
    #{format_lines(reminders)}
    """
  end

  defp format_lines(reminders) do
    reminders
    |> Enum.with_index(1)
    |> Enum.map(fn {text, number} -> "#{number}. #{text}" end)
    |> Enum.join("\n")
  end
end
