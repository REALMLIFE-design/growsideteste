class_name PastelheiraDoBar
extends RefCounted

## Fatia 3620: Pastelheira do Bar, A pastelheira do bar fritava o pastel na hora para a visita..

const PRECO_PASTEL := 9283
const GORJETA_PASTEL := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PASTEL)
	comprada = true

static func gorjeta_pastel() -> int:
	return GORJETA_PASTEL if comprada else 0
