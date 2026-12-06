defmodule MeuBot.Commands.Ajuda do
  @moduledoc """
  Comando `!ajuda`: textos com a lista de comandos e o aviso de comando não encontrado.
  """

  def run do
    """
    **Comandos disponíveis**
    `!ajuda` - mostra esta lista
    `!tempo` - mostra o clima atual em Fortaleza
    `!pokemon <nome>` - mostra os dados de um Pokémon
    `!conv <valor> <de> <para>` - converte um valor entre duas moedas
    `!fato` - mostra um fato curioso traduzido para o português
    `!lembrar <texto>` - guarda um lembrete para você
    `!lembretes` - mostra os seus lembretes
    """
  end

  def not_found do
    """
    **Comando não encontrado!** Utilize:
    `!ajuda` - para exibir a lista de comandos
    """
  end
end
