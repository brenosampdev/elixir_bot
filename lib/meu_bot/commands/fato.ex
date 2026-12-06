defmodule MeuBot.Commands.Fato do
  @moduledoc """
  Comando `!fato`: busca um fato curioso em inglês na Useless Facts
  e traduz para o português com a MyMemory.
  """

  alias MeuBot.Http

  @fact_url "https://uselessfacts.jsph.pl/api/v2/facts/random?language=en"
  @translation_url "https://api.mymemory.translated.net/get"

  def run do
    @fact_url
    |> Http.get_json()
    # |> IO.inspect()
    |> translate()
    |> format()
  end

  defp translate({:ok, %{"text" => text}}) do
    query = URI.encode_query(%{q: text, langpair: "en|pt"})
    Http.get_json("#{@translation_url}?#{query}")
  end

  defp translate(_result) do
    {:error, :request_failed}
  end

  defp format({:ok, %{"responseStatus" => 200, "responseData" => %{"translatedText" => text}}}) do
    """
    ## **Você sabia?**
    #{text}
    """
  end

  defp format(_result) do
    "Não foi possível consultar a API nesse momento. Tente novamente mais tarde."
  end
end
