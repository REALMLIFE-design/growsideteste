class_name GeladeiraDeLaticiniosDoAdega
extends RefCounted

## Fatia 3866: Geladeira de Laticinios da Adega, A geladeira de laticinios da adega conservava os produtos frios..

const PRECO_LATICINIOS := 9529
const GORJETA_LATICINIOS := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_LATICINIOS)
	comprada = true

static func gorjeta_laticinios() -> int:
	return GORJETA_LATICINIOS if comprada else 0
