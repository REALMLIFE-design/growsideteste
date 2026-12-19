class_name GamelaDaAdega
extends RefCounted

## Fatia 1460: a gamela de madeira na entrada da adega recebia a farinha do dia e a visita que metia a mão na gamela provava a farofa doce e pedia o tira-gosto e cada visita rendia prata

const PRECO_gamela := 3229
const GORJETA_gamela := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_gamela)
	comprada = true

static func gorjeta_gamela() -> int:
	return GORJETA_gamela if comprada else 0
