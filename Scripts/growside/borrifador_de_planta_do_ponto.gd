class_name BorrifadorDePlantaDoPonto
extends RefCounted

## Fatia 1397: o borrifador de plástico no balcão do ponto refrescava a folha da planta da entrada e a visita que borrifava a planta já entrava na conversa com o dedo molhado e cada visita rendia prata

const PRECO_BORRIFADOR := 3040
const GORJETA_BORRIFADOR := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BORRIFADOR)
	comprada = true

static func gorjeta_borrifador() -> int:
	return GORJETA_BORRIFADOR if comprada else 0
