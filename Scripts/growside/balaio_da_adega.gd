class_name BalaioDaAdega
extends RefCounted

## Fatia 1480: o balaio de cipó na entrada da adega recolhia as compras da feira e a visita que chegava com o balaio cheio ficava conversando sobre o preço do tudo e cada visita rendia prata

const PRECO_balaio := 3289
const GORJETA_balaio := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_balaio)
	comprada = true

static func gorjeta_balaio() -> int:
	return GORJETA_balaio if comprada else 0
