defmodule BotDiscord.Consumer do
  use Nostrum.Consumer
  alias BotDiscord.Commands

  def handle_event({:MESSAGE_CREATE, msg, _ws_state}) do
    if !msg.author.bot and String.starts_with?(msg.content, "!") do
      case String.split(msg.content, " ") do
        ["!ajuda"] -> Commands.ajuda(msg)
        ["!comandos"] -> Commands.ajuda(msg)
        ["!dado"] -> Commands.dado(msg)
        ["!conselho"] -> Commands.conselho(msg)
        ["!pokemon", nome] -> Commands.pokemon(msg, nome)
        ["!crypto", moeda] -> Commands.crypto(msg, moeda)
        ["!conv", v, de, para] -> Commands.converter_moeda(msg, [v, de, para])
        ["!traduzir", de, para | texto] -> Commands.traduzir(msg, [de, para | texto])
        ["!github", user] -> Commands.github(msg, user)
        ["!lembrar" | resto] -> Commands.lembrar(msg, Enum.join(resto, " "))
        ["!lembretes"] -> Commands.listar_lembretes(msg)
        # O _ captura qualquer coisa que comece com ! mas não foi listada acima
        _ -> Commands.erro_comando(msg)
      end
    end
  end
end
