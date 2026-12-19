class_name CartazDaLinhaDoPonto
extends RefCounted

## Fatia 3042: o cartaz da linha do ponto reescrito a caneta anunciava a tarifa nova da semana e a visita que leu o cartaz da linha em voz alta avisou a fila toda e cada visita rendia prata

const PRECO_CARTAZLINHA := 7975
const GORJETA_CARTAZLINHA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CARTAZLINHA)
	comprada = true

static func gorjeta_cartazlinha() -> int:
	return GORJETA_CARTAZLINHA if comprada else 0
