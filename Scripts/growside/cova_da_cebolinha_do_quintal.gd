class_name CovaDaCebolinhaDoQuintal
extends RefCounted

## Fatia 2876: a cova da cebolinha do quintal renasce depois de cada corte na terra molhada e a visita que cortava a cebolinha da cova levava o verde pro tempero do frango e cada visita rendia prata

const PRECO_COVACEBOLINHA := 7477
const GORJETA_COVACEBOLINHA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_COVACEBOLINHA)
	comprada = true

static func gorjeta_covacebolinha() -> int:
	return GORJETA_COVACEBOLINHA if comprada else 0
