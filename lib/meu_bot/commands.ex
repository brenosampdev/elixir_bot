defmodule MeuBot.Commands do
  @moduledoc """
  Porta de entrada dos comandos do bot: uma função pública por comando.
  Cada função devolve o texto que será enviado como resposta.
  A implementação de cada comando fica em um módulo próprio, na pasta `commands/`.
  """

  alias MeuBot.Commands.Ajuda
  alias MeuBot.Commands.Conv
  alias MeuBot.Commands.Fato
  alias MeuBot.Commands.Pokemon
  alias MeuBot.Commands.Tempo

  def ajuda do
    Ajuda.run()
  end

  def not_found do
    Ajuda.not_found()
  end

  def tempo do
    Tempo.run()
  end

  def pokemon(args) do
    Pokemon.run(args)
  end

  def conv(args) do
    Conv.run(args)
  end

  def fato do
    Fato.run()
  end
end
