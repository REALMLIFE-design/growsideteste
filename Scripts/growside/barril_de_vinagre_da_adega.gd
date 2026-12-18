class_name BarrilDeVinagreDaAdega
extends RefCounted

## Fatia 1325: o barril de vinagre no fundo da adega temperava a salada do tira-gosto e o fregues que provava levava um vidrinho pra casa e cada visita rendia prata

const PRECO_BARRIL := 2824
const GORJETA_BARRIL := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BARRIL)
	comprada = true

static func gorjeta_barril() -> int:
	return GORJETA_BARRIL if comprada else 0
