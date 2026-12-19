class_name PanoDeBocaDoBar
extends RefCounted

## Fatia 3592: Pano de Boca do Bar, O pano de boca do bar limpava a visita entre um gole e outro..

const PRECO_BOCA := 9255
const GORJETA_BOCA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BOCA)
	comprada = true

static func gorjeta_boca() -> int:
	return GORJETA_BOCA if comprada else 0
