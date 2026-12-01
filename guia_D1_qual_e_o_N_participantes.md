# Guia do Dia 1 — Qual é o N?

**Uso:** atividade de 15 min no Bloco A1.2 (trabalho em duplas, depois discussão). 
**Parte A** é distribuída aos participantes 
**Parte B** (gabarito).

---

## Parte A — Casos (distribuir)

Para cada caso, responda:

1. Qual é a **unidade experimental** (a menor unidade atribuída de forma independente a um tratamento 
ou condição)?
2. Qual é o **N** (número de unidades experimentais) **por grupo**?
3. O que são **subamostras, medidas repetidas ou réplicas técnicas** (e não réplicas do tratamento)?
4. Há **confusão** ou **não-independência** entre unidades? Como você analisaria?

**Caso 1 — Aquários.** Dois tratamentos de temperatura de aclimatação (28 °C e 32 °C). 
Cada tratamento é aplicado a 3 aquários, com 10 peixes por aquário. Mede-se o CTmax de cada peixe.

**Caso 2 — Incubadoras.** Uma incubadora a 28 °C e outra a 32 °C, cada uma com 40 ovos de lagarto. 
Mede-se a velocidade de corrida dos filhotes (80 filhotes no total).

**Caso 3 — Indivíduos isolados, medidas repetidas.** 20 lagartos em terrários individuais; 
10 sorteados para a dieta A e 10 para a dieta B. A velocidade de corrida de cada lagarto é medida 5 vezes.

**Caso 4 — Ninhada dividida.** 8 ninhadas de rã. Cada ninhada é dividida em dois tanques: um a 24 °C e 
outro a 28 °C, cada tanque com 15 girinos. Mede-se a massa de cada girino ao final.

**Caso 6 — Espécies.** 12 espécies de anuros, 5 indivíduos por espécie. Relaciona-se o CTmax médio de cada 
espécie com a temperatura máxima do seu habitat.


---

## Parte B — Gabarito

| Caso | Unidade experimental | N por grupo | O que **não** é réplica | Problema e solução |
|---|---|---|---|---|
| 1 | **Aquário** (a temperatura é aplicada ao aquário) | **3** | Os 10 peixes por aquário 
(subamostras) | 
Pseudorreplicação se os 30 peixes forem tratados como independentes. Analise a média por aquário 
ou use modelo misto com aquário como efeito aleatório. OBS: Com apenas 3 aquários por grupo, 
o poder é baixo: prefira mais aquários com menos peixes cada. |
| 2 | **Incubadora** | **1** | Os 40 ovos por incubadora | Pseudorreplicação **simples**: 
temperatura e incubadora são totalmente confundidas (umidade, vibração, posição). 
Não há como separar o efeito da temperatura. Soluções: várias incubadoras por temperatura; 
ou repetir o ensaio em rodadas, sorteando a cada rodada qual incubadora recebe qual 
temperatura (N = nº de rodadas). |
| 3 | **Lagarto** (cada animal é atribuído individualmente a uma dieta) | **10** | 
As 5 medidas por lagarto (medidas repetidas) | 
As 5 medidas servem para estimar o desempenho do indivíduo e a repetibilidade. 
Use a média por lagarto ou modelo misto com lagarto como efeito aleatório. 
Tratar as 50 medidas por dieta como independentes é pseudorreplicação. |
| 4 | **Tanque** (a temperatura é aplicada ao tanque) | **8** (um tanque por ninhada 
em cada temperatura) | Os 15 girinos por tanque | 
A **ninhada é um bloco**: cada ninhada contribui com um tanque para cada tratamento, 
então a variação entre ninhadas sai da comparação. 
Modelo: tratamento + ninhada (bloco), com o tanque como unidade. Se os girinos fossem 
criados individualmente, a unidade seria o girino. |
| 6 | **Espécie** | **12** (e o n **efetivo é menor** por causa da filogenia) | 
Os 5 indivíduos por espécie (descrevem a variação dentro da espécie) | 
Espécies aparentadas não são independentes (demonstração filogenética: 
61 % de falsos positivos na regressão comum, 5 % com PGLS). 
Use método filogenético comparativo e incorpore a variação intraespecífica. 
Poucas espécies, e pouco espalhadas na filogenia, resultam em poder muito baixo. |


### Perguntas de discussão (5 min)

1. Em quais casos o **mesmo número de animais** poderia dar **mais informação** com outra organização?
2. Em quais casos é **impossível** corrigir na análise e é preciso **mudar o delineamento**? (Casos 2 e 5, pergunta 2.)
3. Qual é a diferença entre **réplica**, **subamostra**, **medida repetida** e **réplica técnica**?
4. Como **você** responderia a essas quatro perguntas para o seu projeto?