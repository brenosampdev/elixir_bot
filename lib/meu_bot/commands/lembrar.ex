defmodule MeuBot.Commands.Lembrar do
  @moduledoc """
  Comando `!lembrar <texto>` guarda um lembrete para o usuário que enviou a mensagem.
  """

  alias MeuBot.Store

  def run(_user_id, []) do
    "Utilize: `!lembrar <texto>`, por exemplo `!lembrar estudar para a prova`"
  end

  def run(user_id, words) do
    Store.add(user_id, Enum.join(words, " "))
    "Lembrete salvo! Utilize `!lembretes` para ver a sua lista."
  end
end
