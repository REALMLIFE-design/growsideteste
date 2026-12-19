class_name TachoDeDoceDoBar
extends RefCounted

## Fatia 2313: tacho de doce que fervia a geleia de goiaba e cada visita rendia prata

const PRECO_TACHODOCE := 5788
const GORJETA_TACHODOCE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TACHODOCE)
	comprada = true

static func gorjeta_tachodoce() -> int:
	return GORJETA_TACHODOCE if comprada else 0
