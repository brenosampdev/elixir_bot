defmodule MeuBot.Commands.Pokemon do
  @moduledoc """
  Comando `!pokemon <nome>`: consulta a PokeAPI e mostra os dados de um Pokémon.
  """

  alias MeuBot.Http

  @base_url "https://pokeapi.co/api/v2/pokemon"

  def run([]) do
    "Utilize: `!pokemon <nome>`, por exemplo `!pokemon pikachu`"
  end

  def run(words) do
    words
    |> normalize_name()
    |> fetch()
    |> format()
  end

  defp normalize_name(words) do
    words
    |> Enum.join("-")
    |> String.downcase()
    |> String.replace(~r/[^a-z0-9-]/u, "")
  end

  defp fetch("") do
    {:error, :not_found}
  end

  defp fetch(name) do
    Http.get_json("#{@base_url}/#{name}")
  end

  defp format({:ok, pokemon}) do
    """
    **#{String.capitalize(pokemon["name"])}** (nº #{pokemon["id"]})
    **Tipos:** #{format_types(pokemon["types"])}
    **Altura:** #{pokemon["height"] / 10} m
    **Peso:** #{pokemon["weight"] / 10} kg
    #{pokemon["sprites"]["front_default"]}
    """
  end

  defp format({:error, :not_found}) do
    "Pokémon não encontrado. Confira o nome, por exemplo `!pokemon pikachu`"
  end

  defp format({:error, :request_failed}) do
    "Não foi possível consultar a PokeAPI agora. Tente novamente."
  end

  defp format_types(types) do
    types
    |> Enum.map(fn item -> item["type"]["name"] end)
    |> Enum.join(", ")
  end
end
