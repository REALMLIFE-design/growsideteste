class_name ToldoDaFeiraDaEsquina
extends RefCounted

## Fatia 2969: o toldo da feira da esquina de lona listrada esticava entre os dois postes da banca e a visita que se abrigou no toldo da feira esperou o pano passar sem se molhar e cada visita rendia prata

const PRECO_TOLDOFEIRA := 7756
const GORJETA_TOLDOFEIRA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TOLDOFEIRA)
	comprada = true

static func gorjeta_toldofeira() -> int:
	return GORJETA_TOLDOFEIRA if comprada else 0
