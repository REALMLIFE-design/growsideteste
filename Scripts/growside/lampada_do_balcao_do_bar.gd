class_name LampadaDoBalcaoDoBar
extends RefCounted

## Fatia 1963: a lampada do balcao do bar acendia o vidro do fim de tarde com o brilho amarelo do costume e o fregues que encostava na lampada do balcao do bar pedia mais uma rodada na luz e cada visita rendia prata

const PRECO_LAMPADABALCAO := 4738
const GORJETA_LAMPADABALCAO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_LAMPADABALCAO)
	comprada = true

static func gorjeta_lampadabalcao() -> int:
	return GORJETA_LAMPADABALCAO if comprada else 0
