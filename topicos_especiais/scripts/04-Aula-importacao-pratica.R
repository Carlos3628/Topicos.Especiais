library(tidyverse)
games <- read_csv("dados/dados_games_v1_limpo_150.csv")


# 1) Monte um pipeline que:
# - use games
# - crie a coluna custo_por_gb
#   cálculo: preco_rs / tamanho_gb
# - crie a coluna nota_por_hora
#   cálculo: nota_metacritic / tempo_medio_horas
# - selecione id_jogo, titulo, custo_por_gb e nota_por_hora
# - mostre as 15 primeiras linhas

games |> mutate(
  custo_por_gb = preco_rs / tamanho_gb,
  nota_por_hora = nota_metacritic / tempo_medio_horas
) |> select(id_jogo, titulo, custo_por_gb, nota_por_hora)

# 2) Monte um pipeline que:
# - use games
# - crie a coluna preco_mais_50
#   cálculo: preco_rs + 50
# - crie a coluna tamanho_mais_10
#   cálculo: tamanho_gb + 10
# - selecione titulo, preco_rs, preco_mais_50, tamanho_gb e tamanho_mais_10
# - mostre as 12 primeiras linhas

games |> mutate(
  preco_mais_50 = preco_rs + 50,
  tamanho_mais_10 = tamanho_gb + 10
) |> select(titulo, preco_rs, preco_mais_50, tamanho_gb, tamanho_mais_10) |> head(12)


# 3) Monte um pipeline que:
# - use games
# - crie a coluna custo_por_hora
#   cálculo: preco_rs / tempo_medio_horas
# - selecione titulo, preco_rs, tempo_medio_horas e custo_por_hora
# - mostre as 10 primeiras linhas

games |> mutate(
  custo_por_hora = preco_rs / tempo_medio_horas
) |> select(titulo, preco_rs, tempo_medio_horas, custo_por_hora) |> head(10)


# 4) Monte um pipeline que:
# - use games
# - crie duas novas colunas:
#   nota_mais_5 = nota_metacritic + 5
#   nota_menos_10 = nota_metacritic - 10
# - selecione titulo, nota_metacritic, nota_mais_5 e nota_menos_10
# - mostre as 15 primeiras linhas

games |> mutate(
  nota_mais_5 = nota_metacritic + 5,
  nota_menos_10 = nota_metacritic - 10
) |> select(titulo, nota_metacritic, nota_mais_5, nota_menos_10) |> head(15)


# 5) Monte um pipeline que:
# - use games
# - crie a coluna tamanho_mb
#   cálculo: tamanho_gb * 1024
# - selecione titulo, tamanho_gb, tamanho_mb
# - mostre as 10 primeiras linhas

games |> mutate(
  tamanho_mb = tamanho_gb * 1024
) |> select(titulo, tamanho_gb, tamanho_mb) |> head(10)


# 6) Monte um pipeline que:
# - use games
# - crie duas novas colunas:
#   custo_por_gb = preco_rs / tamanho_gb
#   nota_por_gb = nota_metacritic / tamanho_gb
# - selecione titulo, custo_por_gb e nota_por_gb
# - gere summary() no final

games |> mutate(
  custo_por_gb = preco_rs / tamanho_gb,
  nota_por_gb = nota_metacritic / tamanho_gb
) |> select(titulo, custo_por_gb, nota_por_gb) |> summary()


# 7) Monte um pipeline que:
# - use games
# - selecione apenas as variáveis numéricas
# - crie a coluna custo_por_hora
#   cálculo: preco_rs / tempo_medio_horas
# - gere summary() no final

glimpse(games) #Para ver as numericas
games |> select(preco_rs, tamanho_gb, nota_metacritic, tempo_medio_horas, ano_lancamento) |> summary()
