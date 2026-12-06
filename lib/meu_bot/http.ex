defmodule MeuBot.Http do
  @moduledoc """
  Faz requisições GET às APIs e devolve o corpo da resposta já convertido de JSON.
  """

  def get_json(url) do
    url
    |> HTTPoison.get()
    |> handle_response()
  end

  defp handle_response({:ok, %HTTPoison.Response{status_code: 200, body: body}}) do
    decode(body)
  end

  defp handle_response({:ok, %HTTPoison.Response{status_code: 404}}) do
    {:error, :not_found}
  end

  defp handle_response({:ok, %HTTPoison.Response{}}) do
    {:error, :request_failed}
  end

  defp handle_response({:error, %HTTPoison.Error{}}) do
    {:error, :request_failed}
  end

  defp decode(body) do
    case Jason.decode(body) do
      {:ok, data} -> {:ok, data}
      {:error, _reason} -> {:error, :request_failed}
    end
  end
end
