class_name BarrilDeCarvalhoDaAdega
extends RefCounted

## Fatia 1236: o barril de carvalho encostado no balcao da adega soltava aquele cheiro de madeira boa e a visita pedia uma dose so pra sentir o aroma e cada visita rendia prata

const PRECO_BARRIL := 2569
const GORJETA_BARRIL := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BARRIL)
	comprada = true

static func gorjeta_barril() -> int:
	return GORJETA_BARRIL if comprada else 0
