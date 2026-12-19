class_name CopoDeVidroDoBar
extends RefCounted

## Fatia 3617: Copo de Vidro do Bar, O copo de vidro do bar gelava o chope da visita no balcao..

const PRECO_VIDRO := 9280
const GORJETA_VIDRO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_VIDRO)
	comprada = true

static func gorjeta_vidro() -> int:
	return GORJETA_VIDRO if comprada else 0
