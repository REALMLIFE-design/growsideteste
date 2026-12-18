class_name CocadaDaAdega
extends RefCounted

## Fatia 1835: a cocada da adega chegava doce do tabuleiro da cozinha e o fregues que mordia a cocada da adega lembrava do sertão na primeira mordida e cada visita rendia prata

const PRECO_cocada := 4354
const GORJETA_cocada := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_cocada)
	comprada = true

static func gorjeta_cocada() -> int:
	return GORJETA_cocada if comprada else 0
