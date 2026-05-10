defmodule BotDiscord.Store do
  use GenServer

  @file_path "storage.json"

  def start_link(_) do
    GenServer.start_link(__MODULE__, %{}, name: __MODULE__)
  end

  def salvar_lembrete(usuario, texto) do
    GenServer.call(__MODULE__, {:salvar, usuario, texto})
  end

  def listar_lembretes(usuario) do
    GenServer.call(__MODULE__, {:listar, usuario})
  end

  @impl true
  def init(_) do
    case File.read(@file_path) do
      {:ok, content} -> {:ok, Jason.decode!(content)}
      {:error, _} -> {:ok, %{}} # Se o arquivo não existir, inicia vazio
    end
  end

  @impl true
  def handle_call({:salvar, usuario, texto}, _from, state) do
    novo_estado = Map.update(state, usuario, [texto], fn lista -> [texto | lista] end)
    File.write!(@file_path, Jason.encode!(novo_estado))
    {:reply, :ok, novo_estado}
  end

  @impl true
  def handle_call({:listar, usuario}, _from, state) do
    {:reply, Map.get(state, usuario, []), state}
  end
end
