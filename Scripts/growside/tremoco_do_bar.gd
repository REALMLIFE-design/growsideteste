class_name TremocoDoBar
extends RefCounted

## Fatia 1678: o tremoço do bar temperava a tigela da mesa de bar e o fregues que descascava o tremoço do bar esticava a prosa da rodada e cada visita rendia prata

const PRECO_tremoco := 3883
const GORJETA_tremoco := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_tremoco)
	comprada = true

static func gorjeta_tremoco() -> int:
	return GORJETA_tremoco if comprada else 0
