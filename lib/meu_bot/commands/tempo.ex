defmodule MeuBot.Commands.Tempo do
  @moduledoc """
  Comando `!tempo`: consulta a Open-Meteo e mostra o clima atual em Fortaleza.
  """

  alias MeuBot.Http

  @url "https://api.open-meteo.com/v1/forecast?latitude=-3.7172&longitude=-38.5431" <>
         "&current=temperature_2m,apparent_temperature,relative_humidity_2m,wind_speed_10m,weather_code"

  def run do
    @url
    |> Http.get_json()
    |> format()
  end

  defp format({:ok, %{"current" => current}}) do
    """
    **Clima agora em Fortaleza:** #{describe(current["weather_code"])}
    **Temperatura:** #{current["temperature_2m"]} °C (sensação de #{current["apparent_temperature"]} °C)
    **Umidade:** #{current["relative_humidity_2m"]} %
    **Vento:** #{current["wind_speed_10m"]} km/h
    """
  end

  defp format(_result) do
    "Não foi possível consultar a Open-Meteo agora. Tente novamente."
  end

  defp describe(0) do
    "céu limpo"
  end

  defp describe(code) when code in 1..2 do
    "parcialmente nublado"
  end

  defp describe(3) do
    "nublado"
  end

  defp describe(code) when code in 45..48 do
    "neblina"
  end

  defp describe(code) when code in 51..57 do
    "garoa"
  end

  defp describe(code) when code in 61..67 or code in 80..82 do
    "chuva"
  end

  defp describe(code) when code in 71..77 or code in 85..86 do
    "neve"
  end

  defp describe(code) when code in 95..99 do
    "trovoada"
  end

  defp describe(_code) do
    "condição não identificada"
  end
end
