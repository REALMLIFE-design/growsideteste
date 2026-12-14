# GROWSIDE

Jogo mobile de mundo aberto: você é **Nino D Scott**, sai do trabalho humilhante
no Depósito Boa Carga Logística e decide viver do gosto que gosta — do quintal
de um trailer até dominar a cidade com a facção **Smoke Way**.

Godot 4.4 · base GTA-Mobile (MIT, Manik Sharma) · offline · alvo ~1GB em celular modesto.

## Como o jogo começa

"3 anos, 2 meses, 11 dias no Depósito Boa Carga Logística. Hoje o Seu Waldo
esqueceu meu nome de novo. Então é isso: eu vou viver do gosto que eu gosto."
— Nino D Scott, no prólogo do quintal.

Do plantio no quintalzinho (escavar → plantar → regar → colher, tudo minigame)
até o respeito que faz a polícia pensar duas vezes.

## O que já está no jogo

- **Plantio & venda**: quintal em minigame, esquina com 7 clientes de memória,
  Ponto próprio batizado (padrão Smoke Way) com venda passiva.
- **O Calor**: a atenção da cidade sobe com venda no olho — polícia corre atrás,
  apreende, e você corre (fuga sempre possível).
- **A gangue**: Pilão, Vidraceira e Seu Dino — papéis reais (venda, olho, cuidado)
  e vínculo que cresce com a convivência, com falas por nível.
- **Os Bicos**: laranja → cartão clonado → lavagem de grana (suja e limpa).
- **Comendador Baião**: aliança com o chefão, encomendas e respeito.
- **Da Maré & Temporadas**: rival, tributo, dominação da quadra, loop de temporadas.
- **O Celular**: banco da brisa, contatos, controle da rádio, casa e ajustes.
- **Baile do Set & Central Smokeway**: baile cíclico com venda premium e
  entregas de carro com prazo.
- **Moradias**: do trailer à cobertura — menos Calor, colheita melhor.
- **Eventos da quebrada**: blitz, chuva e rush em ciclo.
- **O Fim da Brisa**: marcos permanentes e final supremo com duas escolhas.
- **Rádio da Brisa**: BRISA FM sintetizada sem copyright + SUA PLAYLIST
  (coloque seus MP3/OGG em `user://music`).
- **Save completo**: o Caderninho grava tudo em JSON com autosave.

## Estado honesto

- 20 fatias implementadas (ver [docs/ROADMAP.md](docs/ROADMAP.md)), empilhadas
  em PRs draft na ordem de merge #1→#23.
- Suíte de contratos: 127 testes OK (`python3 tests/test_growside_contracts.py`).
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
