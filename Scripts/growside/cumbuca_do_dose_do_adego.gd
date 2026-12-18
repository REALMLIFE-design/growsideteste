class_name CumbucaDoDoseDoAdego
extends RefCounted

## Fatia 3125: a cumbuca do dose do adego de cabaça rajada media a dose generosa da casa no balcao e a visita que encheu a cumbuca do dose recebeu a borda cheia da confianca e cada visita rendia prata

const PRECO_CUMBUCADOSE := 8224
const GORJETA_CUMBUCADOSE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CUMBUCADOSE)
	comprada = true

static func gorjeta_cumbucadose() -> int:
	return GORJETA_CUMBUCADOSE if comprada else 0
