# =============================================================================
# ATIVIDADE: Espécies como réplicas
# -----------------------------------------------------------------------------
# Ideia: duas características que evoluíram de forma INDEPENDENTE (não há
# relação biológica entre x e y) aparecem "correlacionadas" quando tratamos as
# espécies como pontos independentes, porque espécies aparentadas se parecem.
# Os dados aqui são simulados.
# Pacotes: ape, nlme (nlme já vem com o R)
# =============================================================================
library(ape)
library(nlme)
set.seed(2026)

n_sp  <- 40      # espécies por "estudo comparativo"
nsim  <- 400    # nº de estudos simulados (aumente para 1000 se o computador nao for lento)

simular_estudo <- function(n_sp) {
  arv <- rcoal(n_sp)                                # árvore ultramétrica aleatória (a cada simulação, cria uma árvore nova)
  arv$tip.label <- paste0("sp", seq_len(n_sp))
  x <- rTraitCont(arv, model = "BM", sigma = 1)     # característica 1 (evoluiu por movimento browniano)
  y <- rTraitCont(arv, model = "BM", sigma = 1)     # característica 2, EVOLUIU SEPARADAMENTE de x (random walk; ainda que tenha 5% de chance de acharmos uma relação ao acaso, quando ela não existe)
  list(arv = arv, d = data.frame(sp = names(x), x = as.numeric(x), y = as.numeric(y)))
}

analisar <- function(e) {
  p_ols  <- summary(lm(y ~ x, data = e$d))$coefficients["x", "Pr(>|t|)"]  
  m_pgls <- gls(y ~ x, data = e$d,
                correlation = corBrownian(phy = e$arv, form = ~ sp))   # x e y (traits) simulados independentemente # correlation =corBrownian
  p_pgls <- summary(m_pgls)$tTable["x", "p-value"]
  c(OLS = p_ols, PGLS = p_pgls)
}

# --- 1) Um estudo, para olhar (uma árvore filogenética, uma simulação) ---------------------------------------------------
um <- simular_estudo(n_sp)
plot(um$arv, show.tip.label = FALSE, main = "Uma filogenia simulada (40 espécies)")
plot(y ~ x, data = um$d, pch = 19, main = "x e y são independentes (por construção)")
abline(lm(y ~ x, data = um$d), col = "firebrick", lwd = 2)
round(analisar(um), 4)

# --- 2) Taxa de falsos positivos ---------------------------------------------------
p <- replicate(nsim, analisar(simular_estudo(n_sp))) # estou rodando 400 simulações 
falsos_positivos <- rowMeans(p < 0.05)
falsos_positivos          # esperado: PGLS perto de 0,05; OLS muito acima (ao acaso, isto é,
                            # você pode achar uma relação entre x e y, até com PGLS!; 
                              #por causa do erro tipo I, inflando graus de liberdade)


# Perguntas aos participantes:
#  a) Em que ponto do desenho do estudo (e não da análise) o problema nasce?
#  b) Quem faz um estudo com 40 espécies tem n = 40? Quando n_efetivo é menor?
#  c) Qual é o paralelo com tanques/ninhadas (Tutorial de pseudoreplicação)?
##     (unidade que NÃO é atribuída de forma independente = pseudorreplicação)

# --- 3) O que aconteceu? --------------------------------------------------------------

# Em OLS cada espécie conta como uma observação independente (pseudoréplica). 
# Mas espécies aparentadas compartilham história evolutiva: o "n efetivo" é MENOR que 40.

# O PGLS (mínimos quadrados generalizados filogenéticos) usa a árvore para modelar a 
 #covariância esperada entre espécies sob movimento browniano.

# Você usa a filogenia para construir uma matriz de covariância filogenética que vai modelar 
        #a dependência dos resíduos da regressão (i.e. os desvios que as espécies tem da reta)
# Quando você simula por Brownian Motion, você espera que espécies mais próximas (p.ex. espécies irmãs) 
  # desviem mais similarmente da reta do que espécies mais distantes.


# --- 4) Link com os Dias 4-5: da árvore à matriz de correlação ------------

# O professor visitante usa a MESMA ideia numa meta-análise: a árvore vira uma matriz
# de correlação entre espécies (ape::vcv, corr = TRUE) que entra no modelo como efeito aleatório. 
# Hoje só estamos revisando a matriz (de correlação filogenética). Por isso os nomes das espécies na planilha
# precisam ser Genus_species e iguais aos nomes das pontas da árvore.
# (Árvore FICTÍCIA de 6 espécies, apenas para a demonstração)
arv_demo <- read.tree(text = paste0(
  "(((Rhinella_marina:150,Rana_temporaria:150):50,Xenopus_laevis:200):150,",
  "((Anolis_sagrei:160,Pogona_vitticeps:160):30,Gallus_gallus:190):160);"))
A <- vcv(arv_demo , corr = TRUE)   # correlação entre espécies sob movimento browniano # rodar: A <- vcv(arv_demo), 
                                        # quando você assume Brownian Motion
round(A, 2)                        # espécies próximas têm correlação alta; distantes, baixa 
                                  # (esses valores sao branch lenghts (comprimento de ramos compartilhados); 
                                    # com esses valores você transforma em correlação)

# Checagem de nomes: o que está na planilha precisa estar na árvore
planilha_especies <- c("Rhinella_marina", "Rana_temporaria", "Anolis_sagrei", "Gallus_gallus", "Rana temporaria")
setdiff(planilha_especies, arv_demo$tip.label)   # "Rana temporaria" (espaço em vez de _) não encontra
# Se a planilha tiver menos espécies que a árvore, mantenha só as pontas usadas:
# arv_usada <- keep.tip(arv_demo, intersect(planilha_especies, arv_demo$tip.label))

sessionInfo()
