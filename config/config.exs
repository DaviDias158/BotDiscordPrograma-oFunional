import Config

# 1. Resolve o aviso de depreciação do Tesla (Soft-deprecated)
config :tesla, disable_deprecated_builder_warning: true

# 2. Configura o Nostrum para o Bot funcionar
# Substitua 'SEU_TOKEN_AQUI' pelo token do seu bot no portal do Discord
config :nostrum,
  token: System.get_env("DISCORD_TOKEN") || "token",
  gateway_intents: [
    :guild_messages,    # Para receber mensagens em servidores
    :message_content,   # OBRIGATÓRIO para ler o conteúdo (!ping, !cep, etc)
    :direct_messages    # Para responder no privado, se necessário
  ]

# Configura o Tesla para usar o hackney como adaptador padrão
config :tesla, adapter: Tesla.Adapter.Hackney
