class_name AperitivoDoBar
extends RefCounted

## Fatia 1668: o aperitivo do bar abria a conversa na tirinha da casa e o fregues que aceitava o aperitivo do bar ficava pra rodada inteira e cada visita rendia prata

const PRECO_aperitivo := 3853
const GORJETA_aperitivo := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_aperitivo)
	comprada = true

static func gorjeta_aperitivo() -> int:
	return GORJETA_aperitivo if comprada else 0
