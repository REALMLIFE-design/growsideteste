extends RefCounted
class_name FogueteDaTemporada

## Fatia 357: os foguetinhos que a moleque guarda pro fim da
## temporada, comprados no celular por R$220: a virada estoura no
## céu da quebrada e cada temporada fechada rende o gorjeta do estrondo.

const PRECO_FOGUETE := 220
const GORJETA_POR_VIRADA := 10

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_FOGUETE):
		return false
	comprada = true
	return true

static func estrondo() -> int:
	if comprada:
		return GORJETA_POR_VIRADA
	return 0
