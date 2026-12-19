class_name ChapeuDaFilaDoPonto
extends RefCounted

## Fatia 3057: o chapeu da fila do ponto de palha surrada virou a vez da cabeça quente na espera do meio dia e a visita que emprestou o chapeu da fila aliviou o calor da fila inteira e cada visita rendia prata

const PRECO_CHAPEUFILA := 8020
const GORJETA_CHAPEUFILA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CHAPEUFILA)
	comprada = true

static func gorjeta_chapeufila() -> int:
	return GORJETA_CHAPEUFILA if comprada else 0
