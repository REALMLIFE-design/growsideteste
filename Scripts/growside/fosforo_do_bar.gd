class_name FósforoDoBar
extends RefCounted

## Fatia 1623: o fósforo do bar acendia o cigarro da prosa no balcão e o fregues que riscava o fósforo da casa oferecia a primeira brasa da conversa e cada visita rendia prata

const PRECO_fosforo := 3718
const GORJETA_fosforo := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_fosforo)
	comprada = true

static func gorjeta_fosforo() -> int:
	return GORJETA_fosforo if comprada else 0
