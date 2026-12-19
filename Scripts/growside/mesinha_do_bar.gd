class_name MesinhaDoBar
extends RefCounted

## Fatia 1658: a mesinha do bar pousava o copo da conversa na calçada em frente ao balcão e a visita que ocupava a mesinha virava o dono da calçada e cada visita rendia prata

const PRECO_mesinha := 3823
const GORJETA_mesinha := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_mesinha)
	comprada = true

static func gorjeta_mesinha() -> int:
	return GORJETA_mesinha if comprada else 0
