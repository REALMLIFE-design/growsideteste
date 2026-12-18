class_name EsteiraDoPonto
extends RefCounted

## Fatia 1627: a esteira do ponto estendia o tecido da barraca na porta da loja e a visita que via a esteira estendida já sabia que a novidade chegou e cada visita rendia prata

const PRECO_esteira := 3730
const GORJETA_esteira := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_esteira)
	comprada = true

static func gorjeta_esteira() -> int:
	return GORJETA_esteira if comprada else 0
