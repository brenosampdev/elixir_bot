import Config

# O token do bot é lido da variável de ambiente DISCORD_TOKEN quando a
# aplicação inicia. Ele não fica escrito em nenhum arquivo do projeto.
config :nostrum,
  token: System.fetch_env!("DISCORD_TOKEN"),
  gateway_intents: [:guild_messages, :message_content]
