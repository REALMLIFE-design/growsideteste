class_name MapaDaPraiaDaEsquina
extends RefCounted

## Fatia 3469: Mapa da praia, o mapa da praia na esquina marcava a faixa de areia e chamava banho de sol.

const PRECO_PRAIA := 9132
const GORJETA_PRAIA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PRAIA)
	comprada = true

static func gorjeta_praia() -> int:
	return GORJETA_PRAIA if comprada else 0
