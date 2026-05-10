defmodule BotDiscord.ApiClient do
  use Tesla
  plug Tesla.Middleware.JSON

  # 1. SEM PARÂMETRO: AdviceSlip API
  def get_conselho do
    url = "https://api.adviceslip.com/advice"
    case get(url) do
      {:ok, %Tesla.Env{status: 200, body: body}} ->
        json = if is_binary(body), do: Jason.decode!(body), else: body
        json["slip"]["advice"]
      _ -> "Não consegui pensar em um conselho agora..."
    end
  end

  # 2. UM PARÂMETRO (1/2): CoinGecko API
  def get_crypto(moeda) do
    url = "https://api.coingecko.com/api/v3/simple/price?ids=#{String.downcase(moeda)}&vs_currencies=brl"
    case get(url) do
      {:ok, %Tesla.Env{status: 200, body: body}} ->
        json = if is_binary(body), do: Jason.decode!(body), else: body
        case json[String.downcase(moeda)] do
          %{"brl" => preco} -> "O preço de #{moeda} hoje é R$ #{preco}"
          _ -> "Moeda não encontrada."
        end
      _ -> "Erro ao consultar API de Crypto."
    end
  end

  # 3. UM PARÂMETRO (2/2): PokeAPI (Substituindo o CEP)
  def get_pokemon(nome) do
    url = "https://pokeapi.co/api/v2/pokemon/#{String.downcase(nome)}"
    case get(url) do
      {:ok, %Tesla.Env{status: 200, body: body}} ->
        json = if is_binary(body), do: Jason.decode!(body), else: body
        "O Pokemon #{json["name"]} é do tipo: #{Enum.map(json["types"], fn t -> t["type"]["name"] end) |> Enum.join(", ")}"
      {:ok, %Tesla.Env{status: 404}} -> "Pokemon não encontrado!"
      _ -> "Erro ao buscar Pokemon."
    end
  end

  # 4. DOIS OU MAIS (1/2): ExchangeRate API
  def get_conversao(valor_str, de, para) do
    url = "https://api.exchangerate-api.com/v4/latest/#{String.upcase(de)}"

    # Nova lógica para converter a string em número (aceita "50" ou "50.5")
    valor = case Float.parse(valor_str) do
      {f, _} -> f
      :error ->
        case Integer.parse(valor_str) do
          {i, _} -> i * 1.0
          :error -> 0.0
        end
    end

    case get(url) do
      {:ok, %Tesla.Env{status: 200, body: body}} ->
        json = if is_binary(body), do: Jason.decode!(body), else: body

        case json["rates"][String.upcase(para)] do
          nil -> "Moeda de destino não encontrada."
          taxa ->
            total = valor * taxa
            "#{valor_str} #{String.upcase(de)} equivalem a #{Float.round(total, 2)} #{String.upcase(para)}"
        end
      _ -> "Erro ao converter moedas."
    end
  end

  # 5. DOIS OU MAIS (2/2): MyMemory API
  def get_traducao(de, para, texto) do
    url = "https://api.mymemory.translated.net/get?q=#{URI.encode(texto)}&langpair=#{de}|#{para}"
    case get(url) do
      {:ok, %Tesla.Env{status: 200, body: body}} ->
        json = if is_binary(body), do: Jason.decode!(body), else: body
        json["responseData"]["translatedText"]
      _ -> "Erro na tradução."
    end
  end

  # 6. COMBINANDO DUAS APIs: GitHub API (User + Repos)
  def get_github_perfil(username) do
    with {:ok, info} <- buscar_user_github(username),
         {:ok, repos} <- buscar_repos_github(username) do
      "Usuário: #{info["name"]} | Seguidores: #{info["followers"]} | Repositórios Públicos: #{length(repos)}"
    else
      {:error, msg} -> msg
    end
  end

  defp buscar_user_github(user) do
    url = "https://api.github.com/users/#{user}"
    case get(url, headers: [{"User-Agent", "Tesla"}]) do
      {:ok, %Tesla.Env{status: 200, body: body}} -> {:ok, if(is_binary(body), do: Jason.decode!(body), else: body)}
      _ -> {:error, "Usuário GitHub não encontrado."}
    end
  end

  defp buscar_repos_github(user) do
    url = "https://api.github.com/users/#{user}/repos"
    case get(url, headers: [{"User-Agent", "Tesla"}]) do
      {:ok, %Tesla.Env{status: 200, body: body}} -> {:ok, if(is_binary(body), do: Jason.decode!(body), else: body)}
      _ -> {:error, "Erro ao buscar repositórios."}
    end
  end
end
