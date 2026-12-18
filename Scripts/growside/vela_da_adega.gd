class_name VelaDaAdega
extends RefCounted

## Fatia 1265: a vela de cera na mesa da adega acendia quando escurecia e o fregues da última dose ficava pro papo a luz de vela e cada visita rendia prata e cada visita rendia prata

const PRECO_VELA := 2644
const GORJETA_VELA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_VELA)
	comprada = true

static func gorjeta_vela() -> int:
	return GORJETA_VELA if comprada else 0
