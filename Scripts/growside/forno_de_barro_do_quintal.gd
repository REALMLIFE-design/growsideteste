class_name FornoDeBarroDoQuintal
extends RefCounted

## Fatia 1621: o forno de barro do quintal assava o pão da manhã no fogo da lenha e a visita que acordava com o cheiro do forno ficava pro café da casa e cada visita rendia prata

const PRECO_fornobarro := 3712
const GORJETA_fornobarro := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_fornobarro)
	comprada = true

static func gorjeta_fornobarro() -> int:
	return GORJETA_fornobarro if comprada else 0
