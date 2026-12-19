class_name BrinquedoDeLataDoQuintal
extends RefCounted

## Fatia 2761: o brinquedo de lata do quintal era o carrinho de lata de goiabada com rodinha de tampa e a visita que empurrava o carrinho na terra batida lembrava do tempo de menino e cada visita rendia prata

const PRECO_BRINQUEDO := 7132
const GORJETA_BRINQUEDO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BRINQUEDO)
	comprada = true

static func gorjeta_brinquedo() -> int:
	return GORJETA_BRINQUEDO if comprada else 0
