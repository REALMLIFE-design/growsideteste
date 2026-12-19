class_name ImpermeavelDaEsquina
extends RefCounted

## Fatia 3660: Impermeavel da Esquina, O impermeavel da esquina protegia a banca quando a chuva chegava..

const PRECO_CHUVA := 9323
const GORJETA_CHUVA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CHUVA)
	comprada = true

static func gorjeta_chuva() -> int:
	return GORJETA_CHUVA if comprada else 0
