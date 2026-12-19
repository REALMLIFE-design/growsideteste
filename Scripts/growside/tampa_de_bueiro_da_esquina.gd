class_name TampaDeBueiroDaEsquina
extends RefCounted

## Fatia 2319: tampa de bueiro marcou o ponto da esquina e cada visita rendia prata

const PRECO_TAMPABUE := 5806
const GORJETA_TAMPABUE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TAMPABUE)
	comprada = true

static func gorjeta_tampabue() -> int:
	return GORJETA_TAMPABUE if comprada else 0
