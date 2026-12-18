class_name ChaveiroDeParedeDoBar
extends RefCounted

## Fatia 2543: O chaveiro de parede do bar, atrás do balcão, com a chave do galpão, da caixa d'água e do segredo do dono.

const PRECO_chavparede := 6478
const GORJETA_chavparede := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_chavparede)
	comprada = true

static func gorjeta_chavparede() -> int:
	return GORJETA_chavparede if comprada else 0
