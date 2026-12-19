class_name CaixinhaDoBilheteDoPonto
extends RefCounted

## Fatia 3157: a caixinha do bilhete do ponto de lata furada no fundo guardou os bilhetes da tarde do vento da guicheta e a visita que conferiu a caixinha do bilhete fechou o turno sem perder a contagem e cada visita rendia prata

const PRECO_CAIXINHABILHETE := 8320
const GORJETA_CAIXINHABILHETE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CAIXINHABILHETE)
	comprada = true

static func gorjeta_caixinhabilhete() -> int:
	return GORJETA_CAIXINHABILHETE if comprada else 0
