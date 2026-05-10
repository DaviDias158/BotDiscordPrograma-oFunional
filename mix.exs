defmodule BotDiscord.MixProject do
  use Mix.Project

  def project do
    [
      app: :bot_discord,
      version: "0.1.0",
      elixir: "~> 1.14", # Ajustado para compatibilidade geral
      start_permanent: Mix.env() == :prod,
      deps: deps()
    ]
  end

  # Configuração da aplicação OTP
  def application do
    [
      extra_applications: [:logger],
      mod: {BotDiscord.Application, []}
    ]
  end

  # Dependências do projeto
  defp deps do
    [
      {:nostrum, "~> 0.10"},
      {:tesla, "~> 1.9"},
      {:jason, "~> 1.4"},
      {:hackney, "~> 1.18"} # Adaptador necessário para o Tesla funcionar
    ]
  end
end
