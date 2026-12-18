class_name CamaDeVaralDoQuintal
extends RefCounted

## Fatia 1946: a cama de varal do quintal balançava o colchão de sol na rede do pano esticado e a visita que deitava na cama de varal do quintal acordava com o cheiro do almoço e cada visita rendia prata

const PRECO_camavaral := 4687
const GORJETA_camavaral := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_camavaral)
	comprada = true

static func gorjeta_camavaral() -> int:
	return GORJETA_camavaral if comprada else 0
