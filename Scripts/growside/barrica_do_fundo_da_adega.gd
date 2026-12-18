class_name BarricaDoFundoDaAdega
extends RefCounted

## Fatia 1975: a barrica do fundo da adega guardava o vinho da colheita com o cheiro da madeira velha e o fregues que provava da barrica do fundo da adega levava a garrafa embrulhada em jornal e cada visita rendia prata

const PRECO_BARRICAFUNDO := 4774
const GORJETA_BARRICAFUNDO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BARRICAFUNDO)
	comprada = true

static func gorjeta_barricafundo() -> int:
	return GORJETA_BARRICAFUNDO if comprada else 0
