---
Disciplina: "Tópicos Especiais em Biologia Comparada I: 
Delineamento Experimental, Coleta de Dados e Síntese de Evidências em Biologia Comparada"
# PPG em Biologia Comparada - FFCLRP - USP
# Docentes: Dr. Rafael P. Bovo; Dr. Nicholas Wu
---
  
# Os tutoriais usam rotinas prontas, de modo que você executará os scripts, observará os resultados e responderá a perguntas.

### Caso precise baixar (download) o material do curso:
# Clone ou baixe este repositório do GitHub. No RStudio, crie um **Novo Projeto** a partir do diretório baixado (`File > New Project > Existing Directory`).

# =============================================================================
# Instalação dos pacotes dos Dias 1 a 5 (rode UMA vez, com internet)
# =============================================================================
# Requisito: R >= 4.3 (o mesmo da página "Setup" do professor visitante) e
#O RStudio já inclui o Quarto. Arquivos .qmd
if (getRversion() < "4.3.0") {
  warning("R ", getRversion(), " é anterior ao 4.3, exigido pelo material do Dia 3. Atualize o R.")
}

# --- 1. Dias 1-2 (docente local) ----------------------------------------------
pacotes_dias_1_2 <- c(
  "tidyverse",   # readr, dplyr, tidyr, stringr, lubridate, ggplot2 (Tutorial 2.2 e figuras)
  "lme4",        # modelos mistos (Tutoriais 1.1 e 2.1)
  "lmerTest",    # p-valores para modelos mistos (Tutorial 1.1)
  "ape",         # filogenias (demonstração do Dia 1)
  "knitr", "rmarkdown"   # para gerar os tutoriais em HTML
)

# --- 2. Dias 3-5 (professor visitante; lista da página "Setup" dele) ----------
pacotes_visitante <- c(
  "pacman",          # p_load(): carrega os pacotes (e instala os que faltam)
  "metafor",         # modelos de meta-análise (escalc, rma, rma.mv ...)
  "clubSandwich",    # variância robusta por agrupamento (cluster-robust)
  "rotl",            # filogenias do Open Tree of Life
  "corrplot",        # gráficos de matrizes de correlação
  "patchwork",       # combinar gráficos do ggplot2
  "readxl",          # ler planilhas Excel
  "here",            # caminhos relativos ao projeto
  "sp",              # distâncias na esfera (meta-análise espacial)
  "downlit", "xml2", # links das funções para a ajuda
  "remotes"          # instalar pacotes do GitHub
)

todos   <- unique(c(pacotes_dias_1_2, pacotes_visitante))
faltam  <- setdiff(todos, rownames(installed.packages()))
if (length(faltam)) install.packages(faltam)

# --- 3. Pacotes do GitHub (também usados pelo prof. visitante) ----------------------
# Exigem internet e podem demorar alguns minutos. Se falharem, avise ao docente:
# eles só são necessários a partir do Dia 4.
# remotes::install_github("daniel1noble/orchaRd", force = TRUE)  # gráficos orchard, I2 e R2
# remotes::install_github("daniel1noble/metaAidR")               # make_VCV_matrix (controle compartilhado)

# Opcional: estimativas de repetibilidade com IC 
# install.packages("rptR")
# Opcional (apenas se quiser acompanhar o material "brms companion" do visitante): brms

# --- 4. Conferência ----------------------------------------------------------
# Tudo deve aparecer como TRUE (orchaRd e metaAidR só depois de instalados do GitHub)
sapply(c(todos, "nlme", "orchaRd", "metaAidR"), requireNamespace, quietly = TRUE)

# Teste final (o mesmo que o professor visitante pede na página "Setup"): deve imprimir
# "Random-Effects Model (k = 13; tau^2 estimator: REML)"
library(metafor)                           # dat.bcg vem junto com o metafor
dat <- escalc(measure = "RR",              # log da razão de riscos
              ai = tpos, bi = tneg,        # vacinados: tuberculose positivo, negativo
              ci = cpos, di = cneg,        # controles: tuberculose positivo, negativo
              data = dat.bcg)
rma(yi = yi, vi = vi, data = dat)

R.version.string   # R >= 4.3 recomendado
