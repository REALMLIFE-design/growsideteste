extends RefCounted
class_name AmuletoDaMadrinha

## Amuleto da madrinha: R$500 na Loja do celular. A fitinha
## abencoada que a madrinha do set prendeu no pulso do Levi.
## Na mesinha da sorte, quando der coroa, o amuleto pede pra
## sorteia de novo: 20% de chance de virar a segunda moeda.

const PRECO_AMULETO := 500
const CHANCE_EXTRA := 0.20

static var comprado := false

static func comprar() -> bool:
	if comprado:
		return false
	if not Grana.gastar(PRECO_AMULETO):
		return false
	comprado = true
	return true

static func segunda_chance() -> bool:
	return comprado
