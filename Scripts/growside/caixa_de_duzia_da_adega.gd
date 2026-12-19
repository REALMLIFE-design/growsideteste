class_name CaixaDeDuziaDaAdega
extends RefCounted

## Fatia 2530: A caixa de duzia da adega, de madeira com nome pintado, que ja levou ovos pra festa e hoje guarda os cadernos antigos.

const PRECO_caixduzia := 6439
const GORJETA_caixduzia := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_caixduzia)
	comprada = true

static func gorjeta_caixduzia() -> int:
	return GORJETA_caixduzia if comprada else 0
