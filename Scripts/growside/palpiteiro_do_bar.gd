class_name PalpiteiroDoBar
extends RefCounted

## Fatia 1288: o caderninho de palpite no balcão do bar guardava o placar que cada um chutava pro jogo de domingo e quem acertava ganhava a gelada da casa e cada visita rendia prata

const PRECO_PALPITE := 2713
const GORJETA_PALPITE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PALPITE)
	comprada = true

static func gorjeta_palpite() -> int:
	return GORJETA_PALPITE if comprada else 0
