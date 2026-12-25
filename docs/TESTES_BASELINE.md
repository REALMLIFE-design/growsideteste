# Growside — Linha de base dos testes (25/12/2026)

Registro da primeira varredura da suíte `tests/test_growside_contracts.py`.

## Como rodar

A suíte tem **16.784 testes** em 4.180 classes. Rodar tudo de uma vez com
`python3 tests/test_growside_contracts.py` estoura tempo/memória do sandbox.
Use o executor em blocos:

```bash
python3 tools/run_test_chunks.py          # tudo, em lotes de 150 classes
python3 tools/run_test_chunks.py 450 1400 # só um intervalo
```

A suíte é estática: lê o texto dos scripts, não abre a Godot.

## Estado encontrado (antes)

- 513 falhas.
- 2 skips conhecidos (`IdentidadeNinoContracts`, PR #2).

### Bugs de verdade (corrigidos)

| Arquivo | Problema | Correção |
|---|---|---|
| `Scripts/player.gd` | O commit 2443c3c3 cortou o arquivo de 390 para 54 linhas, terminando em `func add_money(amount:int):` sem corpo. Perdeu vida/regen, marmita, colete, save, arsenal e armas. | Restaurado de 4852883f (390 linhas) e reaplicado `story_spawn_position` em `load_game`. |
| `Scripts/npc_spawner.gd` | O commit 327a83d1 apagou `npc_cenas` e `navigation_region`, mas o código continuava usando os dois. | Restaurado do pai (57 linhas) e reaplicado `story_spawn_position` com fallback para posição aleatória. |

### Contratos desatualizados após a Conversão USA (corrigidos nos testes)

A conversão USA (commits de 22/12) renomeou textos e personagens, mas não
atualizou a suíte:

- **Testes `test_fatia_NNNN_botao_e_persistencia`** (459 asserts alterados): o
  rótulo do botão em `celular.gd` passou de "do quintal" para "do backyard". O
  teste agora lê o rótulo atual.
- `Fatia11CelularContracts`: contatos agora são Big Tony, Roxy, Cass Vane, Ivy,
  Comendador Baiao e Da Mare.
- `Fatia18VinculosContracts`: falas em inglês e nomes novos; variável local
  `n` em `mini(nivel(n) + 1, NIVEL_MAXIMO)`.
- `GerenteDaFaccaoContracts`: `NOME := "Ivy"`.
- `MenusESplashContracts`: menu principal em inglês (`Start`, `Continue`,
  `Config`) e `_on_start_game_pressed`.
- `Texturas3DCidadeContracts`: autoload `CityTextureApplicatorRT`.
- Testes de README (`Fatia21DocsContracts`, `Fatia50DocsContracts`): o README
  foi reescrito na conversão USA. A revisão viu que esses testes tinham ficado
  fracos; o README ganhou a seção "Estado dos testes e do build" (e a versão
  da engine foi corrigida de 4.7+ para 4.4, igual ao `project.godot`), e os
  testes agora verificam fatos concretos (16.784 testes, 0 falhas, 2 skips,
  `tools/run_test_chunks.py`, artifact `growside-debug-apk`).

## Revisão (olhos frescos)

- `player.gd` e `npc_spawner.gd` diferem dos commits bons (4852883f e
  pai de 327a83d1) somente nas linhas de `story_spawn_position`.
- `story_spawn_position` agora está definido em `scenes/Main.tscn`:
  Player em `Vector3(0, 2, 0)` (mesmo início sem save, centro do mapa) e
  NPC Spawner em `Vector3(0, 0, 0)` (zero mantém o fallback aleatório no
  nav mesh). Se um dia a narrativa definir outro ponto para o NPC Spawner,
  os 12 NPCs nascem no mesmo ponto.

## Estado depois

- **16.780 testes rodados, 0 falhas, 2 skips** (antes do teste novo).
- Depois entrou `StorySpawnPositionContracts` (4 testes): garante o export
  `story_spawn_position` no player (padrão `(0, 2, 0)`, usado só sem save) e
  no `npc_spawner` (padrão `(0, 0, 0)`, com fallback aleatório no else).
  Total: 16.784 testes.
- Não há Godot no sandbox: nada disso prova que o jogo abre ou roda no Android.
  Falta abrir no editor, rodar a cena principal e gerar APK pelo CI.
