# GROWSIDE — Set Dressing por Bairro

Referencia: `docs/WORLD_BUILDING.md`. Cada bairro lista props, iluminação, atmosfera e densidade para o city generator e para ajuste manual no editor.

## 1. Quebrada (Southside / Oakwood)
- Superficie: asfalto desgastado, calcadas rachadas, terrenos de terra batida.
- Props: casas terreas de madeira/estuque, grades de metal, muros baixos pichados, viela de servico, postes de madeira com fios, barris, lixeiras (trash A/B), dumpster, cones de transito, bodega, loteria, cabine telefonica, placas de sinalizacao, postes de luz.
- Iluminacao: neon 24h no posto, luz fria nas vias, sombras longas ao entardecer.
- Atmosfera: grafites contemporaneos, lixo acumulado nos cantos, acampamentos sob viadutos, carros antigos ao lado de tunados.
- Densidade: alta de props pequenos, media de construcoes, baixa de vegetacao.

## 2. Rua I (corredor comercial)
- Superficie: asfalto liso, calcada larga.
- Props: esquina (banca), bar (sinuca), adega, mercado, cabeleireiro, brecho, postes, lixeiras, caixas de correio, hidrantes, semaforos, bancos, arbustos.
- Iluminacao: luminarias de rua, neon em vitrines.
- Atmosfera: comercio local ativo, movimento de pedestres.
- Densidade: media de props, alta de construcoes comerciais.

## 3. Transicao (avenida)
- Superficie: avenida larga, 2 faixas.
- Props: posto de combustivel (neon 24h), delegacia, lanchonete, oficina, conveniencia, postes, lixeiras.
- Iluminacao: neon do posto, luz de delegacia.
- Atmosfera: passagem da quebrada ao centro, transito intenso.
- Densidade: media.

## 4. Centro / Downtown (Metro Core)
- Superficie: asfalto polido, calcadas largas.
- Props: shopping, predios de apartamentos, hotel, fonte, monumento, arranha-ceus kenney, estacionamento, postes, lixeiras, bancos, planters, bollards, escadas de incendio, neon signs, vendedor de hot dog.
- Iluminacao: telas de LED gigantes, neon, luz fria.
- Atmosfera: moderna, contrastante com ruas secundarias fechadas.
- Densidade: alta de construcoes, media de props.

## 5. Orla / Praia / Pier (Pacific Coast)
- Superficie: areia (sand plane), calcadao, píer de madeira.
- Props: palmeiras, postes de salva-vidas (bush placeholder), lixeiras, bancos, estrutura do pier, roda-gigante (monumento), lojas (mercado, brecho, lanchonete), academia ao ar livre, quadras.
- Iluminacao: sol forte, luz quente, neon nas barracas.
- Atmosfera: turistica, movimentada, Muscle Beach.
- Densidade: media de props, alta de vegetacao (palmeiras).

## 6. Porto (Terminal Bay)
- Superficie: concreto, trilhos de trem.
- Props: pieres de concreto, contêineres (kenney), galpoes (predios), guindaste (watertower), cercas (steel grille), trilhos.
- Iluminacao: luz industrial, refletores.
- Atmosfera: contrabando, docas, perseguições.
- Densidade: alta de contêineres, media de props.

## 7. Area Abandonada (Rust District)
- Superficie: asfalto rachado, terra, poças.
- Props: galpoes desativados, fábricas, sucata (dumpster, barril), carros queimados (bush placeholder), lixo, prédios abandonados, watertower (poste sem luz).
- Iluminacao: pouca luz, postes apagados, sombras.
- Atmosfera: decadente, esconderijos, rachas.
- Densidade: alta de sucata, media de construcoes.

## 8. Montanhas (Mount Titan)
- Superficie: terra, trilhas.
- Props: pinheiros (arvore), arbustos, mirante (monumento), antenas, watertower, cerro, trilhas off-road.
- Iluminacao: neblina, luz difusa.
- Atmosfera: natureza, off-road, bunker abandonado.
- Densidade: alta de vegetacao, baixa de construcoes.

## 9. Lago (Lake Tahoe)
- Superficie: agua, píer de madeira.
- Props: agua (water plane), píer, bancos.
- Iluminacao: reflexos, sol.
- Atmosfera: tranquila, recreativa.
- Densidade: baixa de props.

## 10. Rio (LA River style)
- Superficie: canal de concreto, agua.
- Props: agua (water plane segmentada), ponte.
- Iluminacao: urbana.
- Atmosfera: perseguições de carro.
- Densidade: baixa.

## 11. Pontes (Golden Gate style)
- Superficie: asfalto sobre agua.
- Props: estrada (road), pilares (a criar).
- Iluminacao: luzes de ponte.
- Atmosfera: monumental.
- Densidade: baixa.

## 12. Colina Mansao (Hollywood Hills)
- Superficie: terra, estrada de terra.
- Props: mansao, arbustos, arvores.
- Iluminacao: luxo, LED.
- Atmosfera: alto padrao.
- Densidade: baixa de props, alta de vegetacao.

## Notas de otimizacao
- Cull distance: props pequenos (trash, barril, cone) = 30m; construcoes = 80m; vegetacao = 50m.
- Occlusion: prédios altos em downtown bloqueiam visao.
- Streaming: interiores carregados sob demanda (ver interior_streamer.gd).
