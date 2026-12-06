defmodule MeuBot.Commands.Conv do
  @moduledoc """
  Comando `!conv <valor> <de> <para>`: converte um valor entre duas moedas
  com a cotação da API Frankfurter.
  """

  alias MeuBot.Http

  @base_url "https://api.frankfurter.dev/v1/latest"

  def run([amount, from, to]) do
    amount
    |> parse_amount()
    |> fetch(String.upcase(from), String.upcase(to))
    |> format()
  end

  def run(_args) do
    "Utilize: `!conv <valor> <de> <para>`, por exemplo `!conv 100 USD BRL`"
  end

  defp parse_amount(text) do
    text
    |> String.replace(",", ".")
    |> Float.parse()
  end

  defp fetch({_amount, ""}, currency, currency) do
    {:error, :same_currency}
  end

  defp fetch({amount, ""}, from, to) when amount > 0 do
    query = URI.encode_query(%{amount: amount, base: from, symbols: to})
    Http.get_json("#{@base_url}?#{query}")
  end

  defp fetch(_invalid_amount, _from, _to) do
    {:error, :invalid_amount}
  end

  defp format({:ok, result}) do
    """
    **#{format_number(result["amount"])} #{result["base"]}** = **#{format_rates(result["rates"])}**
    Cotação de #{format_date(result["date"])}
    """
  end

  defp format({:error, :invalid_amount}) do
    "Valor inválido. Utilize um número maior que zero, por exemplo `!conv 100 USD BRL`"
  end

  defp format({:error, :same_currency}) do
    "As duas moedas são iguais. Utilize moedas diferentes, por exemplo `!conv 100 USD BRL`"
  end

  defp format({:error, :not_found}) do
    "Moeda não encontrada. Utilize os códigos de três letras, como USD, BRL e EUR."
  end

  defp format({:error, :request_failed}) do
    "Não foi possível consultar a API nesse momento. Tente novamente mais tarde."
  end

  defp format_rates(rates) do
    rates
    |> Enum.map(fn {currency, value} -> "#{format_number(value)} #{currency}" end)
    |> Enum.join(", ")
  end

  defp format_number(number) do
    :erlang.float_to_binary(number * 1.0, decimals: 2)
  end

  defp format_date(date) do
    date
    |> String.split("-")
    |> Enum.reverse()
    |> Enum.join("/")
  end
end
