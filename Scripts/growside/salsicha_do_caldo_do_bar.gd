class_name SalsichaDoCaldoDoBar
extends RefCounted

## Fatia 3393: A salsicha afundada no caldo, que o fregues caça com o garfo e acha sempre na ultima colherada.

const PRECO_SALSICHACALDO := 9028
const GORJETA_SALSICHACALDO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_SALSICHACALDO)
	comprada = true

static func gorjeta_salsichacaldo() -> int:
	return GORJETA_SALSICHACALDO if comprada else 0
