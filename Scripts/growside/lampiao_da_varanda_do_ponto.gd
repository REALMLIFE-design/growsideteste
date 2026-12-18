class_name LampiaoDaVarandaDoPonto
extends RefCounted

## Fatia 2042: o lampiao da varanda do ponto vigiou a porta até o fechamento com o vidro empoeirado de sempre e a visita que esperou o ponto sob o lampiao da varanda do ponto e cada visita rendia prata

const PRECO_LAMPIAOVARANDA := 4975
const GORJETA_LAMPIAOVARANDA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_LAMPIAOVARANDA)
	comprada = true

static func gorjeta_lampiaovaranda() -> int:
	return GORJETA_LAMPIAOVARANDA if comprada else 0
