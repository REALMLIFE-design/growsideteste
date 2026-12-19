class_name BandeiraDeFestaDaEsquina
extends RefCounted

## Fatia 2374: Bandeira de festa balançando na esquina e cada visita rendia prata

const PRECO_bandfesta := 5971
const GORJETA_bandfesta := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_bandfesta)
	comprada = true

static func gorjeta_bandfesta() -> int:
	return GORJETA_bandfesta if comprada else 0
