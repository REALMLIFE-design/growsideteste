class_name BaldeDeChaoDaAdega
extends RefCounted

## Fatia 2535: O balde de chao da adega, de lata enferrujada, que recolhe a agua da chuva do beiral e lava a calçada ao amanhecer.

const PRECO_baldchao := 6454
const GORJETA_baldchao := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_baldchao)
	comprada = true

static func gorjeta_baldchao() -> int:
	return GORJETA_baldchao if comprada else 0
