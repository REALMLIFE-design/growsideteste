class_name CumbucaDaAdega
extends RefCounted

## Fatia 1275: a cumbuca de barro na mesa da adega servia o amendoim torrado da casa e a visita que provava ficava pro segundo gole e cada visita rendia prata

const PRECO_CUMBUCA := 2674
const GORJETA_CUMBUCA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CUMBUCA)
	comprada = true

static func gorjeta_cumbuca() -> int:
	return GORJETA_CUMBUCA if comprada else 0
