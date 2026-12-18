class_name CarocoDoAbacateDoQuintal
extends RefCounted

## Fatia 2816: o caroco do abacate do quintal brotava no copinho d agua da janela e a visita que plantava o caroco do abacate levava a promessa da muda pro quintal do vizinho e cada visita rendia prata

const PRECO_CAROCO := 7297
const GORJETA_CAROCO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CAROCO)
	comprada = true

static func gorjeta_caroco() -> int:
	return GORJETA_CAROCO if comprada else 0
