defmodule BotDiscord.Commands do
  alias BotDiscord.ApiClient
  alias BotDiscord.Store
  alias Nostrum.Api.Message

  # Comando extra (não conta como API)
  def dado(msg), do: Message.create(msg.channel_id, "Você rolou um: #{Enum.random(1..6)}")

  # Sistema de ajuda
  def ajuda(msg) do
    texto = """
    **Comandos Disponíveis:**
    `!conselho` - Um conselho aleatório.
    `!pokemon <nome>` - Tipo do Pokemon.
    `!crypto <moeda>` - Preço em BRL (ex: bitcoin).
    `!conv <valor> <DE> <PARA>` - Conversão de moeda.
    `!traduzir <DE> <PARA> <texto>` - Tradutor.
    `!github <usuario>` - Informações do perfil + repositórios.
    `!lembrar <texto>` - Salva um lembrete.
    `!lembretes` - Lista seus lembretes.
    `!dado` - Rola um dado de 6 lados.
    """
    Message.create(msg.channel_id, texto)
  end

  # --- Comandos que chamam o ApiClient ---
  def conselho(msg), do: Message.create(msg.channel_id, ApiClient.get_conselho())

  def pokemon(msg, nome), do: Message.create(msg.channel_id, ApiClient.get_pokemon(nome))

  def crypto(msg, moeda), do: Message.create(msg.channel_id, ApiClient.get_crypto(moeda))

  def converter_moeda(msg, [valor, de, para]) do
    Message.create(msg.channel_id, ApiClient.get_conversao(valor, de, para))
  end

  def traduzir(msg, [de, para | resto]) do
    texto = Enum.join(resto, " ")
    Message.create(msg.channel_id, ApiClient.get_traducao(de, para, texto))
  end

  def github(msg, user), do: Message.create(msg.channel_id, ApiClient.get_github_perfil(user))

  # --- Comandos que chamam o Store (Persistência) ---
  def lembrar(msg, texto) do
    id_usuario = to_string(msg.author.id)
    Store.salvar_lembrete(id_usuario, texto) # Usando o alias corretamente aqui
    Message.create(msg.channel_id, "Anotado! Vou me lembrar disso.")
  end

  def listar_lembretes(msg) do
    id_usuario = to_string(msg.author.id)
    lista = Store.listar_lembretes(id_usuario) # E aqui também
    resposta = if lista == [], do: "Você não tem lembretes.", else: "Seus lembretes: #{Enum.join(lista, " | ")}"
    Message.create(msg.channel_id, resposta)
  end

  # Tratamento de erro
  def erro_comando(msg) do
    Message.create(msg.channel_id, "Esse comando não existe ou foi digitado errado. Digite `!ajuda` para ver a lista.")
  end
end
