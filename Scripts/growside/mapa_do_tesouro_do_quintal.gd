class_name MapaDoTesouroDoQuintal
extends RefCounted

## Fatia 3569: Mapa do Tesouro do Quintal, O mapa do tesouro do quintal marcava onde a visita enterrava as moedas do baile..

const PRECO_TESOURO := 9232
const GORJETA_TESOURO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TESOURO)
	comprada = true

static func gorjeta_tesouro() -> int:
	return GORJETA_TESOURO if comprada else 0
