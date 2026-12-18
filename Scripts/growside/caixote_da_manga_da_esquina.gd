class_name CaixoteDaMangaDaEsquina
extends RefCounted

## Fatia 3069: o caixote da manga da esquina cheirava doce antes da banca abrir da manha e a visita que destampou o caixote da manga escolheu a fruta macia do fundo e cada visita rendia prata

const PRECO_CAIXOTEMANGA := 8056
const GORJETA_CAIXOTEMANGA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CAIXOTEMANGA)
	comprada = true

static func gorjeta_caixotemanga() -> int:
	return GORJETA_CAIXOTEMANGA if comprada else 0
