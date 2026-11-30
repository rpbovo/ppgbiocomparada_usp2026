# Delineamento experimental, coleta de dados e síntese de evidências em biologia comparada - PPG em Biologia Comparada -  FFCLRP, USP

# Guia de apoio — Glossário PT ↔ EN dos Dias 1–5

**Uso:** será distribuído no Dia 1 (Bloco A1.1) para ser consultado durante todo o curso. 
As aulas dos Dias 1–2 são em português; o material do professor visitante (Dias 3–5) está em inglês. 
Os termos das duas colunas são os do site e das atividades (<https://nicholaswunz.github.io/meta-analysis-workshop/>).
Quando um termo nosso **não aparece** no material dele, isso está indicado abaixo.

---

## 1. Delineamento e coleta (Dias 1–2)

| Português | English | definição | 
|---|---|---|---|
| unidade experimental | experimental unit | menor unidade atribuída de forma independente a um tratamento · *não aparece no material do prof. visitante* |
| réplica | replicate | repetição **da unidade experimental** (não do animal dentro dela)
| subamostra | subsample | medida de vários animais ou pontos dentro da mesma unidade | 
| réplica técnica | technical replicate | a mesma amostra medida mais de uma vez (poços, triplicata) |
| pseudorreplicação | pseudoreplication | tratar subamostras como se fossem réplicas · *não aparece no material do prof. visitante* |
| medidas repetidas | repeated measures | o mesmo indivíduo medido várias vezes | 
| correlação intraclasse (ICC) | intra-class correlation | fração da variação que está **entre** grupos; o visitante a calcula para efeitos do mesmo estudo | *Fixed, random & multilevel models* |
| efeito de delineamento | design effect | quanto a variância aumenta por causa do agrupamento: 1 + (*m* − 1) × ICC | 
| bloco, blocagem | block, blocking | agrupar unidades semelhantes e comparar tratamentos **dentro** do bloco |
| randomização | randomization | sortear a alocação (o site do visitante escreve "randomization") | 
| "cegamento" | blinding | quem mede não sabe o tratamento · *não aparece no material do visitante* |
| controle | control | grupo de comparação |
| **controle compartilhado** | **shared control** | um mesmo controle usado por vários tratamentos; os contrastes ficam correlacionados · Dia 4, *Complex non-independence* |
| fator de confusão | confounding | outro fator varia junto com o tratamento |
| poder estatístico | statistical power | probabilidade de detectar um efeito que existe |
| tamanho amostral | sample size (*n*) | número de unidades experimentais por grupo |
| efeito mínimo de interesse | smallest effect size of interest | menor diferença que importa biologicamente (em unidades da variável) |
| norma de reação | reaction norm | como o fenótipo muda ao longo de um gradiente ambiental | 
| jardim comum | common garden | criar populações no mesmo ambiente para separar causas | 
| aclimatação | acclimation | resposta fisiológica reversível a uma condição mantida por um tempo · *usada no exemplo do visitante (aclimatação e taxa metabólica)* |
| repetibilidade (R) | repeatability | fração da variação que é **entre** indivíduos, em medidas repetidas · *não aparece no material do visitante* |
| erro de medição | measurement error | variação devida ao instrumento, ao observador, ao ponto final |
| procedimento operacional padrão (POP) | standard operating procedure (SOP) | documento que fixa como a variável é medida |
| dados arrumados | tidy data | uma linha por observação, uma coluna por variável · pré-requisito do visitante (R e `tidyverse`) |
| dicionário de dados | data dictionary | descreve cada coluna: nome, unidade, valores · há um dicionário no site do visitante |
| pré-registro | pre-registration | registrar hipóteses e plano de análise ANTES de coletar · citado em *Systematic review & search* |

---

## 2. Síntese quantitativa (Dias 3–5, professor visitante)

| English  | Português | definição | Onde |
|---|---|---|---|
| meta-analysis | meta-análise | combinar quantitativamente os resultados de vários estudos | *What is meta-analysis?* |
| systematic review | revisão sistemática | busca e seleção de estudos com método explícito e documentado | *Systematic review & search* |
| **PECOST** | PECOST | **P**opulation, **E**xposure, **C**omparator, **O**utcome, **S**tudy design, **T**imeframe | *Systematic review & search* |
| inclusion criteria · screening | critérios de inclusão · triagem | regras e etapas para decidir quais estudos entram | *Systematic review & search* |
| data extraction | extração de dados | tirar de cada artigo média, DP, *n* e moderadores | *Effect sizes* |
| effect size | tamanho de efeito | número que resume a diferença ou a associação, em escala comparável entre estudos | *Effect sizes* |
| mean · SD · *n* | média · DP · *n* | os três números que cada grupo precisa informar | *Effect sizes* |
| standard error (SE) | erro-padrão (EP) | incerteza da média: SD / √*n* (não é o DP!) | *Effect sizes* |
| sampling variance | variância amostral | incerteza de **cada** tamanho de efeito, que entra nos modelos | *Effect sizes* |
| precision · weight | precisão · peso | inverso do erro-padrão · inverso da variância | *Effect sizes* |
| lnRR (log response ratio) | razão de respostas (log) | log da razão entre as médias (só para escala de razão) | *Effect sizes* |
| SMD · Hedges' *g* | diferença média padronizada · *g* de Hedges | diferença entre médias dividida pelo DP combinado | *Effect sizes* |
| *Zr* | *Zr* (transformação *z* de Fisher) | escala em que se combinam correlações | *Effect sizes* |
| lnRR~Q10~ | lnRR~Q10~ | razão de respostas padronizada por 10 °C de diferença | *Effect sizes* (exemplo de Rodgers *et al.* 2021) |
| nuisance heterogeneity | heterogeneidade "incômoda" | variação entre estudos causada só por diferenças de método (por exemplo, a diferença de temperatura) | *Effect sizes*; *Multilevel meta-regression* |
| fixed-effect · random-effects model | modelo de efeito fixo · de efeitos aleatórios | um efeito verdadeiro único · efeitos verdadeiros que variam entre estudos | *Fixed, random & multilevel models* |
| multilevel model | modelo multinível | efeitos aleatórios em mais de um nível (estudo, tamanho de efeito) | *Fixed, random & multilevel models* |
| heterogeneity · I² · τ² | heterogeneidade · I² · τ² | quanto os efeitos variam além do acaso amostral | *Heterogeneity* |
| prediction interval | intervalo de predição | onde cairia o efeito de um **novo** estudo | *Heterogeneity* |
| non-independence | não independência | efeitos que compartilham controle, estudo, espécie ou filogenia | *Complex non-independence* |
| VCV matrix | matriz de variâncias e covariâncias | informa ao modelo a correlação entre erros amostrais | *Complex non-independence* |
| `comparison_ID` | identificador de comparação | mesmo ID = mesmo grupo controle | *Complex non-independence*; `sim_contrast.csv` |
| moderator · meta-regression | moderador · meta-regressão | variável que pode explicar a variação do efeito · modelo que a testa | *Multilevel meta-regression* |
| publication bias | viés de publicação | estudos com resultados "fracos" ficam menos visíveis na literatura | *Publication bias* |
| small-study effect | efeito de estudos pequenos | estudos menores mostram efeitos maiores | *Publication bias* |
| time-lag bias | viés de defasagem temporal | efeitos diminuem com o ano de publicação | *Publication bias* |
| funnel plot | gráfico de funil | efeito × precisão; assimetria sugere viés | *Publication bias* |
| location-scale model | modelo de localização e escala | modela a **média** e a **variabilidade** ao mesmo tempo | *Advanced: variability & location-scale* |
| lnVR · lnCVR | razão de variâncias (log) · razão de CVs (log) | tamanhos de efeito para **diferença de variabilidade** | *Effect sizes*; *Advanced: variability & location-scale* |
| phylogenetic meta-analysis | meta-análise filogenética | usa a árvore para descontar o parentesco entre espécies | *Advanced: phylogenetic & spatial* |
| orchard plot | gráfico "orchard" | resume efeitos médios, intervalos de confiança e de predição, e os pontos individuais | *Heterogeneity*; *Multilevel meta-regression* (pacote `orchaRd`) |

---

## 3. Modelo de organização de arquivos e colunas

| Coluna ou arquivo | Significado |
|---|---|---|
| `study_ID`, `study_year` | identificador e ano do estudo | 
| `species` (`Genus_species`), `taxa` | espécie, no mesmo formato dos nomes da árvore, e grupo | 
| `trait` | variável medida |
| `sex`, `body_size` | moderadores (variáveis que podem explicar o efeito) |
| `comparison_ID` | controle compartilhado | 
| `control_mean`, `control_sd`, `control_n` | média, DP e *n* do controle |
| `treatment_mean`, `treatment_sd`, `treatment_n` | média, DP e *n* do tratamento | 
| `sim_contrast.csv`, `sim_correlation.csv`, `sim_tree.tre`, `sim_spatial_arr.csv` | dados **simulados** das atividades dele (universo conhecido) | 

> **Dica:** o visitante escreve tudo em minúsculas com `_` (`control_mean`) e a espécie como `Genus_species`. Adotar essas convenções no seu banco de dados evita renomear colunas na hora da atividade.
