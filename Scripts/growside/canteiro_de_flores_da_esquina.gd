class_name CanteiroDeFloresDaEsquina
extends RefCounted

## Fatia 2449: O canteiro de flores na quina da esquina, plantado por competicao entre vizinhos e regado por todo mundo que passa.

const PRECO_canteflor := 6196
const GORJETA_canteflor := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_canteflor)
	comprada = true

static func gorjeta_canteflor() -> int:
	return GORJETA_canteflor if comprada else 0
