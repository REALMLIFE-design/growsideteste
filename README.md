# GROWSIDE

Jogo mobile de mundo aberto: você é **Levi D Scott**, sai do trabalho humilhante
no Depósito Boa Carga Logística e decide viver do gosto que gosta — do quintal
de um trailer até dominar a cidade com a facção **Smoke Way**.

Godot 4.4 · base GTA-Mobile (MIT, Manik Sharma) · offline · alvo ~1GB em celular modesto.

## Como o jogo começa

"3 anos, 2 meses, 11 dias no Depósito Boa Carga Logística. Hoje o Seu Waldo
esqueceu meu nome de novo. Então é isso: eu vou viver do gosto que eu gosto."
— Levi D Scott, no prólogo do quintal.

Do plantio no quintalzinho (escavar → plantar → regar → colher, tudo minigame)
até o respeito que faz a polícia pensar duas vezes.

## O que já está no jogo

- **Plantio & venda**: quintal em minigame, esquina com 7 clientes de memória,
  Ponto próprio batizado (padrão Smoke Way) com venda passiva.
- **O Calor**: a atenção da cidade sobe com venda no olho — polícia corre atrás,
  apreende, e você corre (fuga sempre possível).
- **A gangue**: Pilão, Vidraceira, Seu Dino e Sophia (gerente) — funcionários de 19 a 23 anos, com gerência de dinheiro, lucro e vendas de armas
  e vínculo que cresce com a convivência, com falas por nível.
- **Os Bicos**: laranja → cartão clonado → lavagem de grana (suja e limpa).
- **Comendador Baião**: aliança com o chefão, encomendas e respeito.
- **Da Maré & Temporadas**: rival, tributo, dominação da quadra, loop de temporadas.
- **O Celular**: banco da brisa, contatos, controle da rádio, casa e ajustes.
- **Baile do Set & Central Smokeway**: baile cíclico com venda premium e
  entregas de carro com prazo.
- **Moradias**: do trailer à cobertura — menos Calor, colheita melhor.
- **Eventos da quebrada**: blitz, chuva e rush em ciclo.
- **O Fim da Brisa**: marcos permanentes e dois finais que terminam na prisão, preparando a GROWSIDE 2.
- **Rádio da Brisa**: BRISA FM sintetizada sem copyright + SUA PLAYLIST
  (coloque seus MP3/OGG em `user://music`).
- **Save completo**: o Caderninho grava tudo em JSON com autosave.
- **Dicas da Quebrada**: onboarding just-in-time — cada dica aparece uma vez.
- **Contratos do Chefão**: contratos rotativos com prazo nas três áreas
  (venda, cartão, lavagem), pagando respeito e grana.
- **Fiado do Corredor**: agiota com juros de 25%, prazo e cobrança na brisa.
- **Vizinho Dedo-Duro**: colheita a céu aberto chama denúncia; a estufa disfarça.
- **Palmada do Soldado**: suborno que zera o Calor (R$10 por ponto).
- **Fazenda do Ponto**: plantio automatizado com 2+ membros na equipe.
- **Lote do Atacado**: venda em bloco de 20+, paga menos e acorda a Da Maré.
- **Som do Set**: gorjeta na venda com a batida no porta-malas.
- **Radinho do Precinho**: mercado dinâmico — saturação e respiro.
- **Cliente VIP**: a Casa da Dona Sol compra caro sem minigame (reputação 5).
- **Encomenda da Equipe**: manda a gangue vender — com risco de blitz.
- **Turno da Noite**: madrugada paga +20% na esquina.
- **Cidade Viva (v6)**: painel com horário, clima, áreas e reputação; as escolhas mudam preços, Calor e esfriamento, com save próprio no Caderninho.
- **Serra da Cidade (v7)**: novo bairro 3D com teleporte, três missões sequenciais, recompensas, reputação e Calor.
- **Elenco 3D (v8)**: Levi semirrealista em GLB, modelos FBX, preview trocaável e NPCs no cenário.
- **Desafios Diários (v9)**: metas de vendas, Serra e quintal, reset diário, sequência e recompensas persistidas.
- **Campanha Da Quebrada ao Império (v10)**: cinco capítulos, escolhas de força ou estratégia, recompensas, Calor e respeito.
- **Diálogos da Serra com IA local**: Dona Lia, Seu Bruno e Iara com conversas, escolhas, recompensas e save.
- **Diário da Campanha**: dicas por capítulo, registro de progresso e persistência no Caderninho.
- **Missões secundárias da Serra**: plantas, sementes e limpeza com recompensas, Calor e save.
- **Entregas da Serra**: cronômetro, meta no mapa e recompensa por entrega concluída.
- **Farol da Serra**: upgrade permanente que aumenta em R$ 25 por entrega.
- **Mapa do mirante**: upgrade permanente que aumenta em 10 segundos por entrega.
- **Vendedora da Serra**: upgrade de R$ 300 que gera R$ 15 a cada 30 segundos.
- **Guerra de facção PvP**: 8 lutadores jovens com armas de ficção e placar de vitórias.
- **Câmeras do Ponto**: endurece o gatilho de assalto da Da Maré.
- **Óleo do Set**: refino 3 brisa → 1 óleo, vendido só no baile (R$75).
- **Folha da Equipe**: salário por membro; sem grana, vínculo desce.
- **Semente da Feira**: compra de semente no mercado (R$25).
- **Aviso da Brisa**: congela o Calor por 60s.
- **Cartaz do Set**: propaganda efêmera, venda +15% por 2 min.
- **Corrida da Moto**: bico físico de frete com prazo (grana suja).

## Estado honesto

- 49 fatias implementadas (ver [docs/ROADMAP.md](docs/ROADMAP.md)), empilhadas
  em PRs draft na ordem de merge #1→#52.
- Suíte de contratos: 262 testes OK (`python3 tests/test_growside_contracts.py`).
- **APK debug buildável no CI** ([workflow APK debug](.github/workflows/apk-debug.yml),
  artifact `growside-debug-apk`): o CI compila e exporta o APK — baixe o artifact
  da run verde e instale no celular.
- GDScript escrito sem engine no sandbox: validação real de gameplay é no
  editor e no playtest — nada aqui é "testado em jogo" sem dizer.

## Desenvolvimento

- Engine: Godot 4.4 (sem dependências externas além da base).
- Testes: `python3 tests/test_growside_contracts.py`.
- CI: [.github/workflows/apk-debug.yml](.github/workflows/apk-debug.yml) exporta
  APK de debug em push para `main` e `vibe/**`.

## Créditos

- Base GTA-Mobile MIT por Manik Sharma (mapa, carros, NPCs, scripts originais).
- Todo conteúdo GROWSIDE (história, sistemas, texto, falas) é próprio.
- Nada de conteúdo Rockstar. Assets adicionais: próprios ou livres.
