# GROWSIDE — Descrição de Interior das Propriedades

Referencia: `docs/WORLD_BUILDING.md` secao 3 (20 propriedades). Cada item descreve layout interno, garagem e pontos de spawn para implementacao futura.

## Categoria A — Basicas/Baratas

### 1. Trailer / Motorhome Fixo (Salton Sea)
- Interior: sala/quarto unico, cozinha compacta, banheiro minusculo, varanda improvisada de madeira.
- Garagem: vaga aberta para 1 carro (externa).
- Spawn: frente do trailer.

### 2. Casa Terrea Simples na Quebrada (Compton)
- Interior: sala, cozinha americana, 2 quartos, 1 banheiro, quintal pequeno murado.
- Garagem: aberta coberta por zinco, 1 carro.
- Spawn: entrada frontal.

### 3. Casa Geminada de Tijolos (Baltimore)
- Interior: sala no terreo, cozinha nos fundos, 2 quartos no andar superior, banheiro.
- Garagem: nenhuma (vaga na rua).
- Spawn: escada de concreto frontal.

### 4. Apartamento Estudio no Centro Antigo (Bronx)
- Interior: estudio unico, kitchenette, banheiro, escada de incendio externa.
- Garagem: nenhuma (estacionamento publico).
- Spawn: porta do predio.

### 5. Galpao / Garagem Moradia Industrial (Detroit)
- Interior: galpao aberto, mezanino com cama, banheiro improvisado.
- Garagem: portao de enrolar manual, 2 carros.
- Spawn: frente do portao.

## Categoria B — Intermediarias

### 6. Casa Classica de Suburbio (Pasadena/Queens)
- Interior: sala de estar, sala de jantar, cozinha, 3 quartos, 2 banheiros, porao.
- Garagem: para 2 carros.
- Spawn: entrada frontal, garagem.

### 7. Casa de Condominio Moderno (Atlanta/Austin)
- Interior: sala aberta, cozinha integrada, 3 quartos, 2 banheiros, quintal cercado.
- Garagem: fechada, 2 carros.
- Spawn: entrada, garagem.

### 8. Sobrado Urbano com Quintal (Chicago)
- Interior: sala, cozinha, 3 quartos, 2 banheiros, porao/garagem.
- Garagem: porao para 2 carros.
- Spawn: frente, garagem.

### 9. Cabana de Madeira na Floresta (Big Bear)
- Interior: sala com lareira, cozinha, 2 quartos, banheiro, varanda.
- Garagem: externa para 2 off-road.
- Spawn: entrada da cabana.

### 10. Casa de Campo com Pier no Lago (Lake Tahoe)
- Interior: sala, cozinha, 2 quartos, banheiro, deck privativo.
- Garagem: 2 carros.
- Spawn: entrada, pier (barco).

## Categoria C — Apartamentos Modernos

### 11. Loft Industrial (Brooklyn/Arts District)
- Interior: espaco aberto, cozinha ilha, quarto mezanino, banheiro, pé-direito alto.
- Garagem: subsolo para 2 carros.
- Spawn: entrada do predio.

### 12. Apartamento com Terraco (Chicago)
- Interior: sala, cozinha, 2 quartos, 2 banheiros, terraco com jardim e churrasqueira.
- Garagem: 3 carros.
- Spawn: entrada, garagem.

### 13. Apartamento Frente-Mar (Venice/South Beach)
- Interior: sala com varanda de vidro, cozinha, 2 quartos, 2 banheiros.
- Garagem: coberta para 3 carros.
- Spawn: entrada, varanda.

### 14. Cobertura Duplex (San Francisco)
- Interior: 2 andares, escada interna, sala panoramica, 3 quartos, 3 banheiros, terraco.
- Garagem: 4 carros.
- Spawn: elevador, terraco.

## Categoria D — Alto Padrao

### 15. Casa Moderna de Praia (Malibu)
- Interior: 2 andares, paredes de vidro, sala aberta, 4 quartos, 3 banheiros, deck com jacuzzi.
- Garagem: 4 carros.
- Spawn: entrada, garagem, deck.

### 16. Casa Estilo Miami com Marina (Miami Beach)
- Interior: sala ampla, cozinha, 4 quartos, 3 banheiros, deck na agua.
- Garagem: 4 carros + marina para iate.
- Spawn: entrada, marina.

### 17. Penthouse de Luxo (Downtown LA/Manhattan)
- Interior: topo de arranha-ceu, elevador privativo, piscina aquecida, cinema, 4 quartos, 4 banheiros.
- Garagem: subterranea para 6 carros + heliponto.
- Spawn: elevador, heliponto.

## Categoria E — Mansoes

### 18. Mansao Moderna nas Colinas (Hollywood Hills)
- Interior: arquitetura em caixas, paredes de vidro, piscina de borda infinita, 6 quartos, 5 banheiros, home theater.
- Garagem: vitrine para 10+ carros.
- Spawn: entrada, garagem.

### 19. Mansao Classica (Beverly Hills/Palm Beach)
- Interior: terreno murado, jardins, quadra de tenis, piscina olimpica, 8 quartos, 6 banheiros, heliponto.
- Garagem: multiplas garagens.
- Spawn: portao, heliponto.

### 20. Fazenda / Rancho (California/Texas)
- Interior: mansao principal estilo celeiro, estabulo, galpao, pista de pouso.
- Garagem: galpao para colecao + heliponto.
- Spawn: entrada, pista de pouso.

## Implementacao futura
- Cada propriedade vira cena .tscn com interior carregado sob demanda (interior_streamer.gd).
- Garagem define pontos de spawn de veiculos do jogador.
- Compra via placas FOR SALE ou app no celular.
