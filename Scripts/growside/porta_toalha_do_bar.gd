class_name PortaToalhaDoBar
extends RefCounted

## Fatia 2748: o porta-toalha do bar era a ripa de peroba atras da porta e a visita que secava as maos na toalha de rogínio levava o conselho do dono do bar e cada visita rendia prata

const PRECO_PORTATOALHA := 7093
const GORJETA_PORTATOALHA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PORTATOALHA)
	comprada = true

static func gorjeta_portatoalha() -> int:
	return GORJETA_PORTATOALHA if comprada else 0
