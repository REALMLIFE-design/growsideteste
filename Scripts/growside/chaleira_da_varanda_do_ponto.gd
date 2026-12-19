class_name ChaleiraDaVarandaDoPonto
extends RefCounted

## Fatia 2052: a chaleira da varanda do ponto assobiou no fogo manso da manhã com o fundo fuliginoso de sempre e a visita que esperou o café na chaleira da varanda do ponto e cada visita rendia prata

const PRECO_CHALEIRAVARANDA := 5005
const GORJETA_CHALEIRAVARANDA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CHALEIRAVARANDA)
	comprada = true

static func gorjeta_chaleiravaranda() -> int:
	return GORJETA_CHALEIRAVARANDA if comprada else 0
