# MeuBot

Bot para Discord escrito em Elixir com o framework Nostrum.
Trabalho da disciplina T300 - Programação Funcional (Unifor).

## Requisitos

- Elixir 1.20 ou superior
- Um bot criado no [Discord Developer Portal](https://discord.com/developers/applications),
  com a opção **Message Content Intent** ligada (aba *Bot*) e adicionado a um servidor

As dependências (Nostrum, HTTPoison e Jason) são baixadas com `mix deps.get`.
Nenhuma das APIs usadas pelos comandos exige cadastro ou chave.

## Configuração do token

O token é gerado na aba *Bot* do Developer Portal (botão **Reset Token**).
Ele não fica em nenhum arquivo do projeto: o bot lê a variável de ambiente
`DISCORD_TOKEN` ao iniciar (veja `config/runtime.exs`).

No PowerShell:

```powershell
$env:DISCORD_TOKEN = "cole_o_token_aqui"
```

No Linux, no macOS ou no Git Bash:

```bash
export DISCORD_TOKEN="cole_o_token_aqui"
```

A variável vale apenas para o terminal em que foi definida.

## Como executar

No mesmo terminal em que o token foi definido:

```bash
mix deps.get
mix run --no-halt
```

Para abrir o bot com o terminal interativo, use `iex -S mix`
(no PowerShell o comando é `iex.bat -S mix`).

## Organização do código

| Módulo | Arquivo | Responsabilidade |
|---|---|---|
| `MeuBot.Application` | `lib/meu_bot/application.ex` | Ponto de entrada e árvore de supervisão |
| `MeuBot.Consumer` | `lib/meu_bot/consumer.ex` | Recebe os eventos do Discord e despacha os comandos por pattern matching |
| `MeuBot.Commands` | `lib/meu_bot/commands.ex` | Uma função pública por comando; cada uma chama o módulo do comando |
| `MeuBot.Commands.Ajuda` | `lib/meu_bot/commands/ajuda.ex` | Textos do `!ajuda` e do aviso de comando não encontrado |
| `MeuBot.Commands.Tempo` | `lib/meu_bot/commands/tempo.ex` | Comando `!tempo` |
| `MeuBot.Commands.Pokemon` | `lib/meu_bot/commands/pokemon.ex` | Comando `!pokemon` |
| `MeuBot.Commands.Conv` | `lib/meu_bot/commands/conv.ex` | Comando `!conv` |
| `MeuBot.Commands.Fato` | `lib/meu_bot/commands/fato.ex` | Comando `!fato` |
| `MeuBot.Commands.Lembrar` | `lib/meu_bot/commands/lembrar.ex` | Comando `!lembrar` |
| `MeuBot.Commands.Lembretes` | `lib/meu_bot/commands/lembretes.ex` | Comando `!lembretes` |
| `MeuBot.Store` | `lib/meu_bot/store.ex` | GenServer supervisionado que guarda os lembretes e os grava em JSON |
| `MeuBot.Http` | `lib/meu_bot/http.ex` | Requisições GET e conversão da resposta de JSON |

## Comandos

| Comando | Tipo | O que faz | API |
|---|---|---|---|
| `!tempo` | Sem parâmetro | Mostra o clima atual em Fortaleza | [Open-Meteo](https://open-meteo.com/) |
| `!pokemon <nome>` | Um parâmetro | Mostra número, tipos, altura, peso e imagem de um Pokémon | [PokeAPI](https://pokeapi.co/) |
| `!conv <valor> <de> <para>` | Três parâmetros | Converte um valor entre duas moedas | [Frankfurter](https://frankfurter.dev/) |
| `!fato` | Duas APIs combinadas | Busca um fato curioso em inglês na primeira API e traduz o texto para o português na segunda | [Useless Facts](https://uselessfacts.jsph.pl/) e [MyMemory](https://mymemory.translated.net/doc/spec.php) |
| `!lembrar <texto>` | Persistência em JSON | Guarda um lembrete para o usuário que enviou a mensagem | nenhuma (arquivo JSON local) |
| `!lembretes` | Persistência em JSON | Mostra os lembretes do usuário que enviou a mensagem | nenhuma (arquivo JSON local) |
| `!ajuda` | Extra | Mostra a lista de comandos | nenhuma |

Exemplos de mensagens:

```
!tempo
!pokemon pikachu
!conv 100 USD BRL
!fato
!lembrar estudar para a prova
!lembretes
```

## Persistência

Os lembretes ficam no arquivo `dados/lembretes.json`, criado na primeira vez que alguém usa
`!lembrar`. O `MeuBot.Store` lê esse arquivo quando o bot inicia e o regrava a cada novo
lembrete, então os dados continuam disponíveis depois de reiniciar o bot. A pasta `dados/`
está no `.gitignore`.
