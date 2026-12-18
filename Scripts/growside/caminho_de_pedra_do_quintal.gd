class_name CaminhoDePedraDoQuintal
extends RefCounted

## Fatia 1301: o caminho de pedras do portao ate a porta do quintal nao virava lama na chuva e a visita chegava com o sapato limpo e o bom humor junto e cada visita rendia prata

const PRECO_CAMINHO := 2752
const GORJETA_CAMINHO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CAMINHO)
	comprada = true

static func gorjeta_caminho() -> int:
	return GORJETA_CAMINHO if comprada else 0
