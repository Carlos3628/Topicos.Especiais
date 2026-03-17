# AULA PRÁTICA 3 - IMPORTAÇÃO DE DADOS
# Disciplina: Tópicos especiais em ciência da computação
# Nesta aula vamos aprender a importar um arquivo CSV
# e fazer a inspeção inicial de um dataset no R.

# Crie um projeto para seus dados.
# Siga estes passos no RStudio:
# 1. Clique lá em cima no menu em: File > New Project...
# 2. Escolha as opções: New Directory > New Project
# 3. Em "Directory name", digite o nome "topicos_especiais"
# 4. Clique no botão "Create Project"
# 5. Crie 4 pastas dentro da pasta "topicos_especiais": dados, scripts, figuras, resultados.
# Em "dados" vão ficar os datasets. Em "scripts" os scripts com final ".R".
# Em "figuras" os gráficos gerados. Em "resultados" as análises e tabelas

library(tidyverse)

# Até agora nós criamos vetores e tibbles manualmente.
# Agora vamos trabalhar com um arquivo real, salvo fora do R.
# Esse é o primeiro passo de qualquer projeto de ciência de dados.

dados_games <- read_csv("dados/dados_games_v1_limpo_150.csv")

# read_delim() é parecido com read_csv(),
# mas permite importar arquivos com outros separadores.
# Exemplo: ponto e vírgula.

# dados_games <- read_delim("dados_games_v1_limpo_150.csv", delim = ";")

# Quando o arquivo é importado, ele vira uma tabela dentro do R.
# Cada linha representa uma observação.
# Cada coluna representa uma variável.

dados_games

# head() mostra as primeiras linhas do dataset.
# É útil para enxergar rapidamente como a base está organizada.

head(dados_games)

# dim() mostra o tamanho da tabela:
# primeiro o número de linhas, depois o número de colunas.

dim(dados_games)

# glimpse() faz um "raio-x" do dataset.
# Ele mostra nomes das colunas, tipos dos dados e alguns valores.

glimpse(dados_games)

# summary() gera um resumo estatístico rápido das variáveis.

summary(dados_games)

# Como já aprendemos select() na aula passada,
# podemos usá-lo para enxergar apenas algumas colunas.

dados_games |>
  select(id_jogo, titulo, genero, nota_metacritic)

# Como já aprendemos mutate(),
# também podemos criar uma nova variável a partir das existentes.

dados_games <- dados_games |>
  mutate(custo_por_gb = preco_rs / tamanho_gb)

dados_games |> select(custo_por_gb)

names(dados_games)

# E como já vimos summarise(),
# podemos gerar um pequeno resumo matemático da base.

dados_games |>
  summarise(
    media_preco = mean(preco_rs),
    menor_tamanho = min(tamanho_gb),
    maior_nota = max(nota_metacritic)
  )



# --------------------------------------------------
# PRÁTICA GUIADA
# --------------------------------------------------

# 1) Importe o arquivo "dados_games_v1_limpo_150.csv"
# para um objeto chamado base_games.
# Depois mostre:
# - as primeiras linhas
# - as dimensões
# - a estrutura do dataset

base_games <- read_csv("dados/dados_games_v1_limpo_150.csv")
head(base_games)
dim(base_games)
summary(base_games)

# 2) Usando base_games, monte um pipeline que:
# - selecione id_jogo, titulo, genero e nota_metacritic
# - mostre o resultado na tela

base_games |> select(id_jogo, titulo, genero, nota_metacritic)

# 3) Usando base_games, monte um pipeline que:
# - crie a coluna custo_por_gb (preco_rs / tamanho_gb)
# - selecione titulo, preco_rs, tamanho_gb, custo_por_gb
# - mostre as 8 primeiras linhas

base_games <- base_games |> mutate(custo_por_gb = preco_rs / tamanho_gb)
base_games |> select(titulo, preco_rs, tamanho_gb, custo_por_gb)
base_games |> head(8)

# 4) Usando base_games, gere um resumo com summarise() contendo:
# - média do preço
# - média da nota
# - menor tamanho
# - maior tempo_medio_horas

base_games |> summarise(
  media_preco = mean(preco_rs),
  media_nota = mean(nota_metacritic),
  menor_tamanho = min(tamanho_gb),
  maior_tempo = max(tempo_medio_horas)
)


# --------------------------------------------------
# EXERCÍCIOS INDIVIDUAIS
# --------------------------------------------------

# 1) Importe o arquivo "dados_games_v1_limpo_150.csv" para um objeto chamado games.
# Depois rode:
# head(games)
# dim(games)
# glimpse(games)
# summary(games)

games <- read.csv("dados/dados_games_v1_limpo_150.csv")
head(games)
dim(games)
glimpse(games)
summary(games)

# 2) A partir de games, use select() para criar uma visualização
# contendo apenas as colunas:
# id_jogo, titulo, genero, plataforma, nota_metacritic

games |> select(id_jogo, titulo, genero, plataforma, nota_metacritic)

# 3) Monte um pipeline que:
# - use games
# - crie custo_por_gb = preco_rs / tamanho_gb
# - selecione id_jogo, titulo, preco_rs, tamanho_gb, custo_por_gb
# - mostre as 12 primeiras linhas

games |> mutate(custo_por_gb = preco_rs / tamanho_gb) |> select(id_jogo, titulo, preco_rs, tamanho_gb, custo_por_gb)

# 4) Gere um resumo estatístico com summarise() contendo:
# - média do preço
# - média do tamanho
# - média do tempo_medio_horas
# - menor nota
# - maior nota

games |> summarise(
  media_preco = mean(preco_rs),
  media_tamanho = mean(tamanho_gb),
  media_tempo = mean(tempo_medio_horas),
  menor_nota = min(nota_metacritic),
  maior_nota = max(nota_metacritic)
)

# 5) Monte um pipeline que:
# - use games
# - selecione genero, plataforma, preco_rs, nota_metacritic
# - crie preco_mais_20 = preco_rs + 20
# - mostre as primeiras linhas

games |> select(genero, plataforma, preco_rs, nota_metacritic) |>
  mutate(preco_mais_20 = preco_rs + 20) |> head()

# 6) Crie uma nova coluna chamada nota_por_gb
# usando a fórmula nota_metacritic / tamanho_gb.
# Depois mostre:
# titulo, nota_metacritic, tamanho_gb, nota_por_gb

games |> mutate(notas_por_gb = nota_metacritic / tamanho_gb) |> select(titulo, nota_metacritic, tamanho_gb, notas_por_gb)

# 7) Use mutate() e summarise() em um pipeline:
# - crie a coluna custo_por_gb (preco_rs / tamanho_gb)
# - calcule: média de custo_por_gb 
# - menor custo_por_gb
# - maior custo_por_gb

games |> mutate(custo_por_gb = preco_rs / tamanho_gb) |> summarise(
  media_custo_gb = mean(custo_por_gb),
  menor_custo = min(custo_por_gb),
  maior_custo = max(custo_por_gb)
)

# 8) Monte um pipeline que:
# - use games
# - crie custo_por_gb
# - selecione id_jogo, titulo, genero, custo_por_gb, multiplayer
# - mostre as 15 primeiras linhas

games |> mutate(custo_por_gb = preco_rs / tamanho_gb) |> select(
  id_jogo, titulo, genero, custo_por_gb, multiplayer
) |> head(15)

# 9) Crie um resumo com summarise() contendo:
# - média do preço
# - média da nota
# - média do tamanho
# - menor tempo_medio_horas
# - maior tempo_medio_horas
# - média do custo_por_gb
# Dica: antes crie a coluna custo_por_gb.

games |> mutate(custo_por_gb = preco_rs / tamanho_gb) |> summarise(
  media_preco = mean(preco_rs),
  media_nota = mean(nota_metacritic),
  media_tamanho = mean(tamanho_gb),
  menor_tempo = min(tempo_medio_horas),
  maior_tempo = max(tempo_medio_horas),
  media_custo_gb = mean(custo_por_gb)
)

# 10) Monte um pipeline que:
# - use games
# - selecione genero, preco_rs, tamanho_gb, nota_metacritic
# - crie nota_mais_5 = nota_metacritic + 5
# - gere head() ao final

games |> select(genero, preco_rs, tamanho_gb, nota_metacritic) |> mutate(
  nota_mais_5 = nota_metacritic + 5
) |> head()

# 11) Faça uma nova tabela com pipe que:
# - use games
# - selecione apenas as variáveis numéricas
# - gere summary() no final

tabela_games <- games |> select(preco_rs, tamanho_gb, nota_metacritic, tempo_medio_horas, ano_lancamento)

# 12) Escreva em comentários:
# - qual comando mostrou melhor os tipos de dados? glimpse
# - qual comando mostrou melhor as primeiras observações? head
# - qual comando mostrou melhor o tamanho do dataset? dim
# - qual comando mostrou melhor um resumo matemático? summary


# 13) Desafio final:
# Crie um objeto chamado resposta_final usando pipe.
# Ele deve:
# - ler o arquivo
# - criar custo_por_gb
# - selecionar id_jogo, preco_rs, tamanho_gb e custo_por_gb
# - gerar um resumo com summarise() contendo:
#   total_linhas = nrow(.)
#   total_colunas = ncol(.)
#   media_preco = média do preço
#   media_tamanho = média do tamanho

resposta_final <- read.csv("dados/dados_games_v1_limpo_150.csv")
resposta_final |> mutate(custo_por_gb = preco_rs / tamanho_gb) |> select(
  id_jogo, preco_rs, tamanho_gb, custo_por_gb) |> summarise(
    total_linhas = nrow(resposta_final),
    total_colunas = ncol(resposta_final),
    media_preco = mean(preco_rs),
    media_tamanho = mean(tamanho_gb)
  )