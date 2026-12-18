class_name BarricaDeCarvalhoDaAdega
extends RefCounted

## Fatia 1520: a barrica de carvalho no fundo da adega guardava a cachaça envelhecida e o fregues que provava o gole da barrica voltava com a garrafa pra encher e cada visita rendia prata

const PRECO_barrica := 3409
const GORJETA_barrica := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_barrica)
	comprada = true

static func gorjeta_barrica() -> int:
	return GORJETA_barrica if comprada else 0
