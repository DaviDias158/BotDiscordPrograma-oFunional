# BotDiscord - Projeto de Programação Funcional

### 1. Sobre o Projeto

Este projeto consiste em um bot para a plataforma Discord desenvolvido como parte dos requisitos da disciplina de Programação Funcional. O bot interage com diversas APIs REST externas para fornecer informações em tempo real e utiliza conceitos de estado e persistência para gerenciamento de dados do usuário.

**Objetivo:** Aplicar os paradigmas da programação funcional, como imutabilidade, funções puras, pattern matching e gerenciamento de processos isolados (OTP), em uma aplicação prática e integrada.

**Tecnologias Utilizadas:**

* **Elixir:** Linguagem de programação funcional de alta concorrência.
* **Erlang/OTP:** Plataforma para construção de sistemas distribuídos e tolerantes a falhas.
* **Nostrum:** Biblioteca cliente para a API do Discord.
* **Tesla:** Cliente HTTP para consumo de APIs externas.
* **Jason:** Biblioteca para codificação e decodificação de dados JSON.

---

### 2. Pré-requisitos

Para rodar este projeto, você precisará ter instalado em seu ambiente:

* **Erlang/OTP:** Versão 25 ou superior.
* **Elixir:** Versão 1.14 ou superior.
* **Gerenciador Hex:** Gerenciador de pacotes do ecossistema Elixir.

Antes de iniciar, execute os seguintes comandos no seu terminal para garantir que as ferramentas e dependências estejam prontas:

```bash
mix local.hex --force
mix deps.get

```

---

### 3. Configuração e Instalação

1. Faça o download ou clone os arquivos do projeto para sua máquina local.
2. **Gestão de Token:**
* Acesse o arquivo `config/config.exs`.
* Localize a linha que contém o campo `token:`.
* Substitua o valor pelo seu Token `MTUwMjg0MDMxMzg5NzY4NTAyMg.GuLczf.FXrS_FHGBRuk1dHDTKIiN2JSLJQiMdhdXnPo7Q`.
* Alternativamente, você pode definir uma variável de ambiente no seu sistema chamada `DISCORD_TOKEN`.



---

### 4. Como Executar

Com as dependências instaladas e o token configurado, navegue até a pasta raiz do projeto via terminal e execute:

```bash
iex.bat -S mix

```

Este comando compila o código e inicia uma sessão interativa do Elixir (IEx), colocando o bot online imediatamente. O console exibirá logs de conexão caso o token seja válido.

---

### 5. Comandos do Bot (Vitrine)

| Tipo de Requisito | Comando | Descrição |
| --- | --- | --- |
| **Sem parâmetro** | `!conselho` | Retorna uma frase aleatória da API AdviceSlip. |
| **Um parâmetro** | `!pokemon <nome>` | Retorna os tipos de um Pokémon via PokeAPI. |
| **Um parâmetro** | `!crypto <moeda>` | Retorna o preço atual da criptomoeda em BRL via CoinGecko. |
| **Dois ou mais** | `!conv <valor> <DE> <PARA>` | Converte valores entre moedas (ex: `!conv 50 USD BRL`). |
| **Dois ou mais** | `!traduzir <DE> <PARA> <texto>` | Traduz o texto informado entre os idiomas escolhidos. |
| **Persistência** | `!lembrar <texto>` | Salva um lembrete vinculado ao ID do usuário no `storage.json`. |
| **Persistência** | `!lembretes` | Lista todos os lembretes salvos pelo usuário. |
| **Combinado** | `!github <usuario>` | Consome duas APIs (Perfil e Repositórios) para resumir dados do GitHub. |
| **Extras** | `!dado` | Gera um número aleatório de 1 a 6 (lógica interna). |
| **Extras** | `!ajuda` | Exibe a lista completa de comandos e sintaxe. |

---

### 6. Arquitetura e Conceitos Funcionais

* **Supervisão e Processos (GenServer):** O módulo `BotDiscord.Store` utiliza o comportamento `GenServer` para manter o estado dos lembretes de forma assíncrona e segura, isolando a lógica de leitura/escrita em arquivo do restante da aplicação.
* **Tratamento de Dados (Pattern Matching):** O projeto faz uso extensivo de Casamento de Padrões, especialmente no módulo `Consumer` para rotear comandos e no `ApiClient` para tratar respostas HTTP (ex: `{:ok, %Tesla.Env{status: 200, body: body}}`).
* **Imutabilidade:** O estado da aplicação nunca é alterado diretamente. No `Store`, cada novo lembrete gera um novo estado (mapa) que substitui o anterior, respeitando os princípios da imutabilidade do Elixir.

---

### 7. Estrutura de Arquivos

* `lib/bot_discord/api_client.ex`: Centraliza todas as chamadas HTTP e o parsing de dados JSON das APIs externas.
* `lib/bot_discord/commands.ex`: Contém a lógica de processamento das respostas e formatação de mensagens para o Discord.
* `lib/bot_discord/consumer.ex`: Atua como o roteador de eventos do bot, escutando mensagens e direcionando para os comandos corretos.
* `lib/bot_discord/store.ex`: Gerencia a persistência de dados utilizando GenServer e manipulação de arquivos locais.
* `config/config.exs`: Arquivo de configuração de parâmetros do sistema e bibliotecas.
* `storage.json`: Arquivo de banco de dados local utilizado para persistência dos lembretes.
