class_name GalinheiroNovoDoQuintal
extends RefCounted

## Fatia 1511: o galinheiro novo de tela no quintal guardava as pintainha da temporada e a visita que via a pintainha piando entrava na criação pagando a parte e cada visita rendia prata

const PRECO_galinheironovo := 3382
const GORJETA_galinheironovo := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_galinheironovo)
	comprada = true

static func gorjeta_galinheironovo() -> int:
	return GORJETA_galinheironovo if comprada else 0
