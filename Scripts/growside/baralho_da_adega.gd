class_name BaralhoDaAdega
extends RefCounted

## Fatia 1655: o baralho da adega corria a mesa da trucoada do fim de tarde e o fregues que embaralhava o baralho da casa virava o zagueiro da dupla e cada visita rendia prata

const PRECO_baralho := 3814
const GORJETA_baralho := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_baralho)
	comprada = true

static func gorjeta_baralho() -> int:
	return GORJETA_baralho if comprada else 0
