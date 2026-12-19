class_name MesaDoQuintal
extends RefCounted

## Fatia 1266: a mesa de madeira grossa debaixo da árvore do quintal recebia o café da tarde da vila e a visita que sentava nela não queria saber de ir embora e cada visita rendia prata e cada visita rendia prata

const PRECO_MESA := 2647
const GORJETA_MESA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_MESA)
	comprada = true

static func gorjeta_mesa() -> int:
	return GORJETA_MESA if comprada else 0
