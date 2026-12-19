class_name PlacaDeUmViaDaEsquina
extends RefCounted

## Fatia 2614: placa de mao de mao unica torta no poste da esquina

const PRECO_PLACAUMVIA := 6691
const GORJETA_PLACAUMVIA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PLACAUMVIA)
	comprada = true

static func gorjeta_placaumvia() -> int:
	return GORJETA_PLACAUMVIA if comprada else 0
