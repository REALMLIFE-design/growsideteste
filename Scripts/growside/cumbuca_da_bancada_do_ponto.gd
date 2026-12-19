class_name CumbucaDaBancadaDoPonto
extends RefCounted

## Fatia 2032: a cumbuca da bancada do ponto guardou o troco do dia com o barro cozido de sempre e a visita que tirou o doce da cumbuca da bancada do ponto e cada visita rendia prata

const PRECO_CUMBUCAABANCADA := 4945
const GORJETA_CUMBUCAABANCADA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CUMBUCAABANCADA)
	comprada = true

static func gorjeta_cumbucabancada() -> int:
	return GORJETA_CUMBUCAABANCADA if comprada else 0
