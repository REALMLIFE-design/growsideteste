class_name PonchoDeChuvaDaEsquina
extends RefCounted

## Fatia 3840: Poncho de Chuva da Esquina, O poncho de chuva da esquina protegia a banca nos dias de temporal..

const PRECO_CHUVA := 9503
const GORJETA_CHUVA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CHUVA)
	comprada = true

static func gorjeta_chuva() -> int:
	return GORJETA_CHUVA if comprada else 0
