class_name TampaDeBarrilDaAdega
extends RefCounted

## Fatia 2575: A tampa de barril da adega, de madeira com argola, que vira bandeja, tabuleiro e resposta de muita briga.

const PRECO_tampbarril := 6574
const GORJETA_tampbarril := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_tampbarril)
	comprada = true

static func gorjeta_tampbarril() -> int:
	return GORJETA_tampbarril if comprada else 0
