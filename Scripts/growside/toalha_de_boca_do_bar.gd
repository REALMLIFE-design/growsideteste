class_name ToalhaDeBocaDoBar
extends RefCounted

## Fatia 3653: Toalha de Boca do Bar, A toalha de boca do bar acompañava o prato da visita com capricho..

const PRECO_BOCA := 9316
const GORJETA_BOCA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BOCA)
	comprada = true

static func gorjeta_boca() -> int:
	return GORJETA_BOCA if comprada else 0
