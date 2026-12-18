class_name CaixaDeBiscoitoDaAdega
extends RefCounted

## Fatia 1350: a caixa de biscoito amarela no balcão da adega guardava o sequilho da tarde e o fregues que provava um levava a dúzia pra casa de presente e cada visita rendia prata

const PRECO_BISCOITO := 2899
const GORJETA_BISCOITO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BISCOITO)
	comprada = true

static func gorjeta_biscoito() -> int:
	return GORJETA_BISCOITO if comprada else 0
