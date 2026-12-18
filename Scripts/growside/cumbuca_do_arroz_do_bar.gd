class_name CumbucaDoArrozDoBar
extends RefCounted

## Fatia 3008: a cumbuca do arroz do bar de barro branco saia do fogao com o arroz soltinho do dia e a visita que repetiu a cumbuca do arroz pagou a segunda com a primeira no bolso e cada visita rendia prata

const PRECO_CUMBUCAARROZ := 7873
const GORJETA_CUMBUCAARROZ := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CUMBUCAARROZ)
	comprada = true

static func gorjeta_cumbucaarroz() -> int:
	return GORJETA_CUMBUCAARROZ if comprada else 0
