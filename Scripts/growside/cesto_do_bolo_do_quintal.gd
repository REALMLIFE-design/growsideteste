class_name CestoDoBoloDoQuintal
extends RefCounted

## Fatia 3416: Cesto do bolo, o cesto de bolo de milho no quintal esfriava no vento e chamava vizinho.

const PRECO_CESTOBOLO := 9079
const GORJETA_CESTOBOLO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CESTOBOLO)
	comprada = true

static func gorjeta_cestobolo() -> int:
	return GORJETA_CESTOBOLO if comprada else 0
