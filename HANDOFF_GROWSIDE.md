# GROWSIDE — HANDOFF COMPLETO DA SESSÃO (backup de continuação)

> Backup feito em pausa, com ~80% do limite da conta original consumido.
> Este arquivo + o Notion Playbook permitem que OUTRA CONTA continue exatamente de onde parou.
> Jogo: **GROWSIDE** — Godot 4.4, repo `REALMLIFE-design/growside`.

## 1. O que é o projeto

- Jogo mobile brasileiro estilo "vida de quebrada" feito em Godot 4.4, GDScript.
- Loop principal: trabalhar (corrida de taxi, esquina, baile, bar, adega, mercado, quintal, ponto de ônibus, entrega pra Dona Sol etc.), ganhar dinheiro (`Grana.gastar` / `Grana.adicionar`), comprar upgrades.
- Cada **fatia** = 1 upgrade novo = 1 branch = 1 PR draft. PRs empilhados (base do PR N = branch do PR N-1).
- **363 scripts** de upgrades em `Scripts/growside/`, **1545 testes OK (skipped=2)** em `tests/test_growside_contracts.py` (unittest puro, pytest NÃO está instalado — rodar `python3 tests/test_growside_contracts.py`).
- Suíte roda em 0.1s, puramente estática (contratos de texto/código), sem Godot instalado no sandbox — o PR sempre avisa isso no body.

## 2. Pedidos do dono (regras de comportamento)

1. **Continuar sem pausar, sem perguntar, sem narrar** o que está fazendo ("só faz").
2. **1 mecânica = 1 PR**, PRs um atrás do outro, sem esperar resposta.
3. **Anotar TUDO no Notion** (Playbook) a cada fatia, escrito de um jeito que outra conta consiga continuar sozinha. Incluindo lista de skills/agentes instalados.
4. Ao terminar cada fatia, **continuar direto pra próxima**.
5. Usar skills e agentes de desenvolvimento de jogos sempre que possível.

## 3. Padrão EXATO de uma fatia (copiar literalmente)

Sufixo de branch da sessão: **`0870fa`**.

1. `git checkout -b vibe/<slug>-0870fa` **a partir da branch da fatia anterior** (não da main — os PRs são empilhados).
2. Criar `Scripts/growside/<slug>.gd`:
   ```gdscript
   extends RefCounted
   class_name <NomeUnico>
   const PRECO_<X> := 210  # entre 210 e 280
   const EFEITO := 10      # constante de efeito
   static var comprada := false
   static func comprar() -> bool:
       if not Grana.gastar(PRECO_X): return false
       comprada = true
       return true
   static func <gancho>() -> int:
       if not comprada: return 0
       return EFEITO
   ```
   (`comprar()` usa `Grana.gastar`; `PRECO` nomeado por tema do item.)
3. **Escolher gancho**: SEMPRE `grep -i <tema> tests/test_growside_contracts.py` ANTES de escolher onde plugar, pra não colidir com teste existente.
4. Editar o script-alvo: adicionar linha `Grana.adicionar(<Nome>.<gancho>())` (ou `Grana.brisa += ...` para brisa) logo após o gancho da fatia anterior naquele fluxo.
5. Botão no celular: `Scripts/growside/celular.gd`, botão novo após o botão da fatia anterior e antes do bloco `if RadioDoTrailer.comprada:`. Usar `\$` para imprimir "R$" literal no texto do botão.
6. Save/leitura: `Scripts/growside/caderninho.gd` — dict `"<slug>": <Nome>.comprada` no save + leitura `<Nome>.comprada = bool(dados.get("<slug>", false))`.
7. Testes: classe `FatiaN<Nome>Contracts` (unittest, 4 testes: preço, efeito, gancho no alvo, botão/save) inserida ANTES do `if __name__ == "__main__":` em `tests/test_growside_contracts.py`. Teste novo espelha o LITERAL do script (strings exatas).
8. Rodar `python3 tests/test_growside_contracts.py` → deve terminar OK com +4 testes.
9. Commit com:
   ```
   Co-authored-by: REALMLIFE-design <353900638+REALMLIFE-design@users.noreply.github.com>
   ```
10. `git push -u origin vibe/<slug>-0870fa`; PR **draft** com base = branch da fatia anterior. Título/body em `/tmp` por HEREDOC, passar `--title "$(cat /tmp/pr-title.txt)" --body-file /tmp/pr-body.md`. Body padrão: Summary, Verification (suíte + testes), aviso de que Godot não roda no sandbox.
11. **Notion** (connector_notion, via `run_typescript`):
    - `tools.connector_notion.notion_create_pages` com `workspace: 'd2ade713-f7a2-8150-9f3d-000304d59972'`, `parent: {data_source_id: '437de713-f7a2-81c3-b976-000ba6a53a67'}`.
    - Propriedades em formato **LISTA `pages`** (obrigatório — passar propriedades soltas FALHA):
      `'Título'`, `'Tipo': 'PR entregue'`, `'Status': 'Feito'|'Pendente'`, `'Testes': <num>`, `'PR': '<url>'`, `'Notas': 'string'`.
    - Criar página "Fatia N entregue" (Feito) + "Fatia N+1 — próxima a entregar" (Pendente, com o padrão acima resumido).

## 4. Estado exato na pausa

- Branch atual: `vibe/flanela_faxina-0870fa` (tudo commitado e pushado, working tree limpa; último PR: #375).
- Últimos PRs entregues (cadeia empilhada):
  - #322 Fatia 319 Caderninho de Veludo — fiado (`fiado.gd::pagar`, após BoletoDoAcordo), +R$10/pagamento, 1337 testes
  - #323 Fatia 320 Ventarola do Quintal — rega na muda (`quintal.gd::_interagir`, após plantar), +2 brisa/rega, 1341
  - #324 Fatia 321 Sinuca do Bar — venda de óleo no bar (`bar.gd::comprar_oleo`, após CortinaDoBar), +R$10/venda, 1345
  - #325 Fatia 322 Maquina de Suco — entrega Dona Sol (`vip.gd::_entregar`, após BandeijaDaDona), +R$12/entrega, 1349
  - #326 Fatia 323 Balanca do Baile — venda aprovada no baile (`baile.gd::_vender`, após CorrenteDoBaile), +R$13/venda, 1353
  - #327 Fatia 324 Pedidos da Radio — corrida de taxi (`taxi.gd::_viajar`, após AntenaDoTaxi), +R$7/corrida, 1357
  - #328 Fatia 325 Prateleira de Conservas — vender gelada (`adega.gd::vender_gelada`, após VentiladorDaAdega), +R$8/gelada, 1361
  - #329 Fatia 326 Caderno do Caixa — comprar semente no mercado (`mercado.gd::comprar_semente`, após SacolaDaFeira), +R$9/semente, 1365
  - #330 Fatia 327 Carteira de Couro — oferta aprovada na esquina (`esquina.gd::_ofertar`, após CaixaDeGiz; indentação de **8 espaços**, não tabs), +R$12/oferta, 1369
  - #331 Fatia 328 Luminaria do Ponto — venda da rua (`ponto.gd::_process`, após CacimbaDoPonto; indentação de **4 espaços**), +R$9/venda, 1373
  - #332 Fatia 329 Caixa de Fosforo — venda de óleo no baile (`oleo.gd::vender_no_baile`, após PanelaDePressao), +R$8/venda, 1377
  - #334 Fatia 330 Tampinha do Fiado — pagamento de dívida (`fiado.gd::pagar`, após CaderninhoDeVeludo.caixinha_padaria), +R$8/pagamento, 1381, branch `vibe/tampinha-do-fiado-0870fa`
  - #335 Fatia 331 Cafe da Garrafa — fim de cada evento (`eventos.gd::_encerrar`), +R$9/evento, 1385, branch `vibe/garrafa_termica-0870fa`
  - #336 Fatia 332 Bandeirola do Vizinho — virada de temporada (`temporadas.gd::avancar`, após PremioDaTemporada; temporadas.gd usa 4 espaços), +R$11/temporada, 1389, branch `vibe/porta_retrato-0870fa`
  - #337 Fatia 333 Bolsinha do Cartao — cartão aprovado (`bicos.gd::_fazer_cartao`, após ChipDoCartao, dentro do if aprovado; bicos.gd usa 4 espaços), +R$10/aprovado, 1393, branch `vibe/abajur_lampiao-0870fa`
  - #338 Fatia 334 Dado da Mesa — venda de óleo no bar (`bar.gd::comprar_oleo`, após SinucaDoBar.aposta_tacada), +R$7/venda, 1397, branch `vibe/lata_almoco-0870fa`
  - #339 Fatia 335 Isqueiro de Prata — venda errada no baile, caminho de resenha (`baile.gd::_vender`, no else, após IsqueiroDoBaile.caixinha()), +R$12/venda errada, 1401, branch `vibe/isqueiro_prata-0870fa`
  - #340 Fatia 336 Encosto de Gel — corrida de taxi (`taxi.gd::_viajar`, após PedidosDaRadio), +R$10/corrida, 1405, branch `vibe/antena_parcial-0870fa`
  - #341 Fatia 337 Vaso Ornamental — colheita no quintal (`quintal.gd::_interagir` estado COLHIVEL, após CarrinhoDeMao), +R$13/colheita, 1409, branch `vibe/vaso_ornamental-0870fa`
  - #342 Fatia 338 Cafeteira da Sala — entrega Dona Sol (`vip.gd::_entregar`, após MaquinaDeSuco.copo_suco()), +R$11/entrega, 1413, branch `vibe/panela_cafe-0870fa`
  - #343 Fatia 339 Esteira do Caixa — comprar semente no mercado (`mercado.gd::comprar_semente`, após CadernoDoCaixa.troquinho_fiado), +R$10/semente, 1417, branch `vibe/esteira_caixa-0870fa`
  - #344 Fatia 340 Rodinha do Isopor — repor pacote na adega (`adega.gd::repor`, após PortaDaAdega.agradinho_entregador), +R$12/pacote, 1421, branch `vibe/rodinha_isopor-0870fa`
  - #345 Fatia 341 Pombo do Poste — venda aprovada na esquina (`esquina.gd::_ofertar`, após CarteiraDeCouro.gorjeta_trocado; 8 espaços), +R$9/venda, 1425, branch `vibe/pombo_poste-0870fa`
  - #346 Fatia 342 Abrigo do Ponto — venda no ponto de ônibus (`ponto.gd`, após LuminariaDoPonto.gorjeta_luz), +R$8/venda, 1429, branch `vibe/abrigo_ponto-0870fa`
  - #347 Fatia 343 Cerca de Bambu — plantio no quintal (`quintal.gd::_interagir` PRONTO_PLANTAR, após VentarolaDoQuintal.brisa_rega), +3 brisa/plantio, 1433, branch `vibe/cerca_bambu-0870fa`
  - #348 Fatia 344 Flamula do Baile — fim de evento (`eventos.gd::_encerrar`, após CafeDaGarrafa.gorjeta_evento), +R$10/evento, 1437, branch `vibe/flamula_baile-0870fa`
  - #349 Fatia 345 Cumbuca do Fiado — pagamento de fiado (`fiado.gd::pagar`, após TampinhaDoFiado.moedinha_boa), +R$9/pagamento, 1441, branch `vibe/cumbuca_fiado-0870fa`
  - #350 Fatia 346 Pendura do Retrovisor — corrida de taxi (`taxi.gd::_viajar`, após EncostoDeGel.alivio_corrida), +R$8/corrida, 1445, branch `vibe/pendura_taxi-0870fa`
  - #351 Fatia 347 Bolinho da Dona — entrega Dona Sol (`vip.gd::_entregar`, após CafeteiraDaSala.generosidade), +R$12/entrega, 1449, branch `vibe/bolinho_dona-0870fa`
  - #352 Fatia 348 Cesto do Laranja — bico do laranja (`bicos.gd::_fazer_laranja`, após CarrinhoDoLaranja.frete; Grana.grana_suja +=; 4 espaços), +R$11/bico, 1453, branch `vibe/cesto_laranja-0870fa`
  - #353 Fatia 349 Cera da Faxina — faxina (`bicos.gd::_fazer_faxina`, após FardoDoFaxineiro.gorjeta; 4 espaços), +R$9/faxina, 1457, branch `vibe/cera_faxina-0870fa`
  - #354 Fatia 350 Petisco da Casa — venda de óleo no bar (`bar.gd::comprar_oleo`, após DadoDaMesa.aposta_girando; 5º no bar; tabs), +R$10/venda, 1461, branch `vibe/petisco_casa-0870fa`
  - #355 Fatia 351 Esponja do Tanque — lavagem de dinheiro (`bicos.gd::_lavar`, após PeneiraDaLavagem.sobra_lavagem; 3º na lavagem; 4 espaços), +R$13/lavagem, 1465, branch `vibe/esponja_tanque-0870fa`
  - #356 Fatia 352 Fita Zebrada — zelador aprovado (`bicos.gd::_fazer_zelador`, if aprovado após RodinhoDoCorredor; 4º no zelador; 4 espaços), +R$12/zelada, 1469, branch `vibe/fita_zebrada-0870fa`
  - #357 Fatia 353 Adesivo do Onibus — corrida de cobrador (`bicos.gd::_fazer_cobrador`, após PassagemDoBonde; 5º no cobrador; 4 espaços), +R$10/corrida, 1473, branch `vibe/adesivo_onibus-0870fa`
  - #358 Fatia 354 Redinha da Fruta — bico do laranja (`bicos.gd::_fazer_laranja`, após CestoDoLaranja.gorjeta_cesta; Grana.grana_suja +=; 5º no laranja; 4 espaços), +R$8/bico, 1477, branch `vibe/redinha_fruta-0870fa`
  - #359 Fatia 355 Rodo da Faxina — faxina (`bicos.gd::_fazer_faxina`, após CeraDaFaxina.brilho_piso; 4º na faxina; 4 espaços), +R$11/faxina, 1481, branch `vibe/rodo_faxina-0870fa`
  - #360 Fatia 356 Coxinha do Evento — fim de evento (`eventos.gd::_encerrar`, após FlamulaDoBaile.caixinha_baile; 3º nos eventos; tabs), +R$9/evento, 1485, branch `vibe/coxinha_evento-0870fa`
  - #361 Fatia 357 Foguete da Temporada — virada de temporada (`temporadas.gd`, após BandeirolaVizinho.caixinha_vizinho; 3º na virada; 4 espaços), +R$10/temporada, 1489, branch `vibe/foguete_temporada-0870fa`
  - #362 Fatia 358 Caixote da Colheita — colheita no quintal (`quintal.gd` COLHIVEL, após VasoOrnamental.enfeite_colheita; 4º na colheita; 4 espaços), +R$12/colheita, 1493, branch `vibe/caixote_colheita-0870fa`
  - #363 Fatia 359 Registradora do Caixa — semente comprada no mercado (`mercado.gd::comprar_semente`, após EsteiraDoCaixa; 5º no mercado; tabs), +R$10/semente, 1497, branch `vibe/registradora_caixa-0870fa`
  - #364 Fatia 360 Porta Copos da Adega — gelada vendida (`adega.gd::vender_gelada`, após PrateleiraDeConservas.pinguinha_conserva; tabs), +R$9/gelada, 1501, branch `vibe/portacopos_adega-0870fa`
  - #365 Fatia 361 Banco da Calcada — venda do ponto (`ponto.gd`, após AbrigoDoPonto.gorjeta_sombra; 4º no ponto; 4 espaços), +R$8/venda, 1505, branch `vibe/banco_calcada-0870fa`
  - #366 Fatia 362 Esfregao da Faxina — faxina (`bicos.gd::_fazer_faxina`, após RodoDaFaxina.piso_seco; 4º na faxina; 4 espaços), +R$10/faxina, 1509, branch `vibe/esfregao_faxina-0870fa`
  - #367 Fatia 363 Chocolate do Evento — fim de evento (`eventos.gd::_encerrar`, após CoxinhaDoEvento.lanche_fim; 3º nos eventos; tabs), +R$11/evento, 1513, branch `vibe/chocolate_evento-0870fa`
  - #368 Fatia 364 Passadeira do Zelador — zelador aprovado (`bicos.gd::_fazer_zelador`, if aprovado após FitaZebrada.ronda_oficial; 4º no zelador; 4 espaços), +R$11/zelada, 1517, branch `vibe/passadeira_zelador-0870fa`
  - #369 Fatia 365 Notinha do Fiado — pagamento do fiado (`fiado.gd::pagar`, após CumbucaDoFiado.troco_notinha; 6º no fiado; tabs), +R$9/pagamento, 1521, branch `vibe/notinha_fiado-0870fa`
  - #370 Fatia 366 Pamonha do Laranja — bico do laranja (`bicos.gd::_fazer_laranja`, após RedinhaDaFruta.porcao_pronta; Grana.grana_suja +=; 6º no laranja; 4 espaços), +R$12/bico, 1525, branch `vibe/pamonha_laranja-0870fa`
  - #371 Fatia 367 Prendedor da Corda — lavagem (`bicos.gd::_lavar`, após EsponjaDoTanque.espuma_extra; 4º na lavagem; 4 espaços), +R$11/lavagem, 1529, branch `vibe/prendedor_corda-0870fa`
  - #372 Fatia 368 Óleo da Catraca — cobrador (`bicos.gd::_fazer_cobrador`, após AdesivoDoOnibus.som_da_linha; 5º no cobrador; 4 espaços), +R$11/cobrança, 1533, branch `vibe/oleo_catraca-0870fa`
  - #373 Fatia 369 Guardanapo da Gelada — gelada vendida (`adega.gd::vender_gelada`, após PortaCoposDaAdega.apoiador_gelada; 4º extra novo na gelada; tabs), +R$9/gelada, 1537, branch `vibe/guardanapo_gelada-0870fa`
  - #374 Fatia 370 Pipoqueira do Evento — fim de evento (`eventos.gd::_encerrar`, após ChocolateDoEvento.doce_saida; 4º nos eventos; tabs), +R$10/evento, 1541, branch `vibe/pipoqueira_evento-0870fa`
  - #375 Fatia 371 Flanela da Faxina — faxina (`bicos.gd::_fazer_faxina`, após EsfregaoDaFaxina.brilho_fundo; 5º na faxina; 4 espaços), +R$11/faxina, 1545, branch `vibe/flanela_faxina-0870fa`

## 5. Próxima fatia (372) — candidatos

- 4º na rega do quintal (quintal.gd, gancho de brisa — `Grana.brisa +=`), 7º no fiado::pagar (fiado.gd, após NotinhaDoFiado; tabs), 5º na virada de temporada (temporadas.gd, após FogueteDaTemporada; 4 espaços), 5º no mercado comprar_semente (após RegistradoraDoCaixa; tabs), 5º no ponto (ponto.gd, após BancoDaCalcada; 4 espaços).
- Fatias 330–353 cobriram: faxina (2º e 3º), laranja (4º), lavagem (3º), zelador (4º), cobrador (5º), bar (5º), vip (3º), fiado (3º), taxi (3º), bar, adega (2º), esquina (2º), ponto (2º), quintal (2º), eventos (2º), mercado (2º). fiado::pagar (2º), eventos::_encerrar (2º), temporadas::avancar, bicos::_fazer_cartao, bar::comprar_oleo (2º), baile::_vender (else), taxi::_viajar (2º), quintal::_interagir (COLHIVEL e PLANTAR), vip::_entregar (2º), mercado::comprar_semente (2º), adega::repor (2º), esquina::_ofertar (2º), ponto (2º).
- **Regra de ouro: sempre `grep` o tema nos testes antes de escolher o gancho.**

## 6. Nomes de classe já usados (NÃO reutilizar)

~365 classes (`class_name` únicos). Recentes: `CaderninhoDeVeludo`, `VentarolaDoQuintal`, `SinucaDoBar`, `MaquinaDeSuco`, `BalancaDoBaile`, `PedidosDaRadio`, `PrateleiraDeConservas`, `CadernoDoCaixa`, `CarteiraDeCouro`, `LuminariaDoPonto`, `CaixaDeFosforo`, `TampinhaDoFiado`, `CafeDaGarrafa`, `BandeirolaVizinho`, `BolsinhaDoCartao`, `DadoDaMesa`, `IsqueiroDePrata`, `EncostoDeGel`, `VasoOrnamental`, `CafeteiraDaSala`, `EsteiraDoCaixa`, `RodinhaDoIsopor`, `PomboDoPoste`, `AbrigoDoPonto`, `CercaDeBambu`, `FlamulaDoBaile`, `CumbucaDoFiado`, `PenduraDoRetrovisor`, `BolinhoDaDona`, `CestoDoLaranja`, `CeraDaFaxina`, `PetiscoDaCasa`, `EsponjaDoTanque`, `FitaZebrada`, `AdesivoDoOnibus`, `RedinhaDaFruta`, `RodoDaFaxina`, `CoxinhaDoEvento`, `FogueteDaTemporada`, `CaixoteDaColheita`, `RegistradoraDoCaixa`, `PortaCoposDaAdega`, `BancoDaCalcada`, `EsfregaoDaFaxina`, `ChocolateDoEvento`, `PassadeiraDoZelador`, `NotinhaDoFiado`, `PamonhaDoLaranja`, `PrendedorDaCorda`, `OleoDaCatraca`, `GuardanapoDaGelada`, `PipoqueiraDoEvento`, `FlanelaDaFaxina`. Cuidado: `BalancaDePrecisao` já existe em `balanca.gd` (distinta de `BalancaDoBaile`); `IsqueiroDaEsquina` e `IsqueiroDoBaile` já existiam; `VasoDeManjericao` existe (distinto de `VasoOrnamental`). Lista completa: `ls Scripts/growside/`.

## 7. Notas de armadilha aprendidas

- `esquina.gd` usa indentação de 8 espaços; `ponto.gd` de 4 espaços — conferir indentação local do arquivo antes de editar.
- Notion: propriedades SEMPRE como lista `pages`, nunca objeto solto.
- PR base = branch anterior (empilhados); nunca basear na main.
- Branch suffix: `git config --global vibe.branch-suffix` → `0870fa`.
- Godot não instalado: nunca prometer build do jogo, só suíte de contratos.
- Testes rodam com `python3` puro, unittest; `pytest` não existe no sandbox.
- PRs são **draft**.
- Commit com o Co-authored-by acima (identidade da conta dona).

## 8. Onde continuar

1. Ler o Notion Playbook (data source `437de713-f7a2-81c3-b976-000ba6a53a67`) — páginas "Fatia N entregue" e "Fatia N+1 — próxima a entregar".
2. Puxar a última branch da cadeia (`vibe/flanela_faxina-0870fa` ou a mais nova listada nos PRs).
3. Seguir o padrão da seção 3 e abrir a Fatia 372 (base: `vibe/flanela_faxina-0870fa`).
