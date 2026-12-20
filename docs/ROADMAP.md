# GROWSIDE — Registro de Mecânicas & Roadmap

Jogo de mundo aberto, mobile, Godot 4.4, base GTA-Mobile (MIT, Manik Sharma).
Registro vivo: cada fatia implementada move mecânicas de "no papel" para "no jogo".

## Status
- Mecânicas desenhadas no papel: **1000** (números 1–1000, por categoria)
- Meta total: **10.000 mecânicas sentidas** — 1000 escritas + combinações
  cruzadas de sistemas (cliente × bairro × clima × fama × hora × vínculo)
  que cada fatia implementada multiplica de verdade
- Contador oficial sobe a cada fatia entregue, não a cada lista escrita
- Conteúdo adulto: romance e intimidade com fade to black (estilo GTA).
  Sem pornografia explícita — requisito de distribuição (Play Store)

## Categorias (contagem de itens no papel)
- Produção & Plantio: ~90
- Venda & Clientes: ~70
- Facção & Hierarquia: ~65
- Polícia & Risco: ~55
- Bicos & Economia: ~80
- Cidade & NPCs: ~65
- Casa & Lifestyle: ~45
- Celular: ~30
- RP & Vínculos: ~60
- Clima & Mundo vivo: ~30
- Eventos: ~35
- Progresso & Meta: ~40
- Veículos & Smokeways: ~25
- Segredos & Finais: ~10

## Fatias (ordem de implementação)
1. [x] Personagem com paleta própria — PR #1
2. [x] O Trailer: prólogo, quintal, plantio em minigame, HUD da grana — PR #3
3. [x] A Esquina: venda na rua, 7 clientes com memória, reputação — PR #4
4. [x] O Ponto: fundar por R$300, batizar (padrão Smoke Way), venda passiva — PR #6
5. [x] O Calor: medidor de atenção, polícia cat-and-mouse, apreensão — PR #7
6. [x] A Gangue: Pilão/Vidraceira/Seu Dino/Sophia (gerente) — funcionários de 19 a 23 anos, com gerência de dinheiro, lucro e vendas de armas — PR #8
7. [x] Os Bicos: laranja → cartão → lavagem, grana suja e progressão — PR #9
8. [x] O Chefão: Comendador Baião, aliança e encomendas das 3 áreas — PR #10
9. [x] A Cidade: rival Da Maré, pedágio, dominação da quadra e fim da Temporada 1 — PR #11
10. [x] Temporadas: loop macro com escala de preço/Calor e reset das engrenagens — PR #12
11. [x] O Celular do Levi: 5 abas (Início, Banco da Brisa, Contatos, Mídia, Ajustes) — PR #14
12. [x] O Caderninho: save completo em JSON com autosave e versão; save da base em user:// — PR #15
13. [x] O Baile do Set: evento cíclico, venda premium 1.5x, marcar respeito — PR #16
14. [x] Central Smokeway: entregas de carro com prazo, grana suja e respeito — PR #17
15. [x] O Lar do Levi: upgrades do trailer (colchão, estufa, placa SMOKE WAY) — PR #18
16. [x] O Peso do Nome: polícia hesita e apreende menos com a cidade da facção — PR #19
17. [x] O Fim da Brisa: marcos permanentes e dois finais que terminam na prisão, preparando a GROWSIDE 2 — PR #20
18. [x] Vínculos da Equipe: falas por nível, vendedor mais rápido — PR #21
19. [x] Eventos da Quebrada: blitz, chuva e rush em ciclo de 4 minutos — PR #22
20. [x] Moradias: trailer → kitnet → casa → cobertura, menos Calor e mais colheita — PR #23
21. [x] Versão 6 — Cidade Viva: horário, clima, reputação por área, ronda de trabalho, efeitos na economia e no Calor, painel e persistência no Caderninho
22. [x] Versão 7 — Serra da Cidade: novo bairro 3D, teleporte, missões sequenciais, recompensas, reputação, Calor e persistência
23. [x] Versão 8 — Elenco 3D: Levi semirrealista, modelos FBX, preview trocável, NPCs no cenário e seleção persistida
24. [x] Versão 9 — Desafios Diários: metas de vendas, Serra e quintal, reset diário, sequência, recompensas e save
25. [x] Versão 10 — Campanha Da Quebrada ao Império: cinco capítulos, escolhas, consequências, recompensas, Calor, respeito e save
26. [x] Diálogos da Serra com IA local: Dona Lia, Seu Bruno e Iara com conversas, escolhas, recompensas e persistência
27. [x] Diário da Campanha: dicas por capítulo, registro de progresso e persistência no Caderninho
28. [x] Missões secundárias da Serra: plantas, sementes e limpeza com recompensas, Calor e persistência
29. [x] Entregas da Serra: cronômetro, meta no mapa, recompensa por entrega e persistência
30. [x] Farol da Serra: upgrade permanente de R$ 220 que aumenta em R$ 25 por entrega e persistência no save
31. [x] Mapa do mirante: upgrade permanente de R$ 200 que aumenta em 10 segundos por entrega e persistência no save
32. [x] Vendedora da Serra: upgrade de R$ 300 com renda passiva de R$ 15 a cada 30 segundos e persistência no save
33. [x] Levi D Scott: novo nome do protagonista e Sophia como gerente da facção, com dinheiro, lucro e vendas de armas
34. [x] Guerra de facção PvP: 8 lutadores jovens com armas de ficção, batalhas aleatórias e placar persistido

Infra: CI de APK debug com artifact `growside-debug-apk` (44MB) — PR #13.

## Suíte de contratos
`tests/test_growside_contracts.py` — 127 testes, OK (2 skips de PRs não mesclados).
Cada fatia entra com contratos novos; assert antigo só evolui com justificativa comentada.

## Regras de ouro (orçamento)
- Alvo: ~1GB, offline, celular modesto
- Mecânica nova prefere dado/texto/minigame a asset pesado
- Nada de conteúdo Rockstar; base 100% MIT + assets próprios/livres
- Vibe: Rádio da Brisa (BRISA FM sintetizada sem copyright + SUA PLAYLIST local) — PR #5
