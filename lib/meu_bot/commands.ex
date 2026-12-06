defmodule MeuBot.Commands do
  @moduledoc """
  Implementação dos comandos do bot: uma função pública por comando.
  Cada função devolve o texto que será enviado como resposta.
  """

  def ajuda do
    """
    **Comandos disponíveis**
    `!ajuda` - mostra esta lista
    """
  end
  def not_found do
    """
    **Comando não encontrado!** Utilize:
    `!ajuda` - para exibir a lista de comandos
    """
  end
end
