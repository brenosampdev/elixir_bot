# MeuBot

Bot para Discord escrito em Elixir com o framework Nostrum.
Trabalho da disciplina T300 - Programação Funcional (Unifor).

## Requisitos

- Elixir 1.20 ou superior
- Um bot criado no [Discord Developer Portal](https://discord.com/developers/applications),
  com a opção **Message Content Intent** ligada (aba *Bot*) e adicionado a um servidor

## Configuração do token

O token não fica em nenhum arquivo do projeto. O bot lê a variável de ambiente
`DISCORD_TOKEN` ao iniciar (veja `config/runtime.exs`).

No PowerShell:

```powershell
$env:DISCORD_TOKEN = "cole_o_token_aqui"
```

No Linux ou macOS:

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

## Comandos

| Comando | O que faz | API |
|---|---|---|
| `!ajuda` | Mostra a lista de comandos | nenhuma |
