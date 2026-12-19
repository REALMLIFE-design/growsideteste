class_name PanosDeBocaDoBar
extends RefCounted

## Fatia 3753: Panos de Boca do Bar, Os panos de boca do bar acompanhava o prato da visita com capricho..

const PRECO_BOCA := 9416
const GORJETA_BOCA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BOCA)
	comprada = true

static func gorjeta_boca() -> int:
	return GORJETA_BOCA if comprada else 0
