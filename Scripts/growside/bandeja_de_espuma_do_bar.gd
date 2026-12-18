class_name BandejaDeEspumaDoBar
extends RefCounted

## Fatia 2583: A bandeja de espuma do bar, leve e resistente, que desce ladeira cheia de copo sem derramar quase nada.

const PRECO_bandespuma := 6598
const GORJETA_bandespuma := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_bandespuma)
	comprada = true

static func gorjeta_bandespuma() -> int:
	return GORJETA_bandespuma if comprada else 0
