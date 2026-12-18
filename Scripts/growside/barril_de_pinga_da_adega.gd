class_name BarrilDePingaDaAdega
extends RefCounted

## Fatia 2635: o barril de pinga encostado na adega, reserva especial que so abre em dia de festa grande

const PRECO_BARRILPINGA := 6754
const GORJETA_BARRILPINGA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BARRILPINGA)
	comprada = true

static func gorjeta_barrilpinga() -> int:
	return GORJETA_BARRILPINGA if comprada else 0
