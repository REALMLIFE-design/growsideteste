class_name CestariaDeDocesDaEsquina
extends RefCounted

## Fatia 3536: Cestaria de doces, a cestaria de doces na esquina guardava o docinho da banca e chamava a crianca.

const PRECO_DOCES := 9199
const GORJETA_DOCES := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_DOCES)
	comprada = true

static func gorjeta_doces() -> int:
	return GORJETA_DOCES if comprada else 0
