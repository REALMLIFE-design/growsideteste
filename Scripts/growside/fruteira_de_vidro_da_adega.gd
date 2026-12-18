class_name FruteiraDeVidroDaAdega
extends RefCounted

## Fatia 2505: A fruteira de vidro da adega, sobre o balcao, com laranja que mais enfeita do que vende e ainda assim nunca estraga.

const PRECO_frutvidro := 6364
const GORJETA_frutvidro := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_frutvidro)
	comprada = true

static func gorjeta_frutvidro() -> int:
	return GORJETA_frutvidro if comprada else 0
