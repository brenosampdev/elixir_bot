defmodule MeuBot.Commands.Ajuda do
  @moduledoc """
  Comando `!ajuda`: textos com a lista de comandos e o aviso de comando não encontrado.
  """

  def run do
    """
    **Comandos disponíveis**
    `!ajuda` - mostra esta lista
    `!pokemon <nome>` - mostra os dados de um Pokémon
    """
  end

  def not_found do
    """
    **Comando não encontrado!** Utilize:
    `!ajuda` - para exibir a lista de comandos
    """
  end
end
