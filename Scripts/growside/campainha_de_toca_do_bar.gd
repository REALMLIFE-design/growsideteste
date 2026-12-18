class_name CampainhaDeTocaDoBar
extends RefCounted

## Fatia 2598: sineta de toca que o fregues bate pra pedir a rodada

const PRECO_CAMPATOCA := 6643
const GORJETA_CAMPATOCA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CAMPATOCA)
	comprada = true

static func gorjeta_campatoca() -> int:
	return GORJETA_CAMPATOCA if comprada else 0
