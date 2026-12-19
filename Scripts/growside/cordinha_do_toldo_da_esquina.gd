class_name CordinhaDoToldoDaEsquina
extends RefCounted

## Fatia 2984: a cordinha do toldo da esquina esticava a lona no nó do poste e a visita que apertou a cordinha do toldo segurou a feira na hora do vento e cada visita rendia prata

const PRECO_CORDINHOTOLDO := 7801
const GORJETA_CORDINHOTOLDO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CORDINHOTOLDO)
	comprada = true

static func gorjeta_cordinhotoldo() -> int:
	return GORJETA_CORDINHOTOLDO if comprada else 0
