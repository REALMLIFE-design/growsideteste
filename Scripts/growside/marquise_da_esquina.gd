class_name MarquiseDaEsquina
extends RefCounted

## Fatia 2124: a marquise da esquina abrigou a parada da chuva com o telhado gemendo de sempre e a visita que se abrigou na marquise da esquina e cada visita rendia prata

const PRECO_MARQUISE := 5221
const GORJETA_MARQUISE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_MARQUISE)
	comprada = true

static func gorjeta_marquise() -> int:
	return GORJETA_MARQUISE if comprada else 0
