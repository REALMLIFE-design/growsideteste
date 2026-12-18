class_name ToalhaDaMesaDoBar
extends RefCounted

## Fatia 1453: a toalha xadrez da mesa do bar era lavada todo sábado e a visita que sentava na mesa enxuta pedia a gelada e a conversa ia até o meio-dia e cada visita rendia prata

const PRECO_toalhamesa := 3208
const GORJETA_toalhamesa := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_toalhamesa)
	comprada = true

static func gorjeta_toalhamesa() -> int:
	return GORJETA_toalhamesa if comprada else 0
