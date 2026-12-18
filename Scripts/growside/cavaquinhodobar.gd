class_name CavaquinhoDoBar
extends RefCounted

## Fatia 1239: o cavaquinho encostado no balcao do bar puxava roda de samba no fim de tarde e a visita que sabia o refrao ficava ate fechar e cada visita rendia prata

const PRECO_CAVACO := 2578
const GORJETA_CAVACO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CAVACO)
	comprada = true

static func gorjeta_cavaco() -> int:
	return GORJETA_CAVACO if comprada else 0
