class_name MuralDeAvisosDoPonto
extends RefCounted

## Fatia 1272: o mural de cortiça na parede do ponto pregava o aviso da partida de futebol da vila e a visita liu o mural e ficava pro jogo e cada visita rendia prata

const PRECO_MURAL := 2665
const GORJETA_MURAL := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_MURAL)
	comprada = true

static func gorjeta_mural() -> int:
	return GORJETA_MURAL if comprada else 0
