class_name BalancaDePratoDaAdega
extends RefCounted

## Fatia 2525: A balanca de prato da adega, de ferro enferrujado, que pesa arroz, feijao e a palavra dada sem errar um grama.

const PRECO_balprato := 6424
const GORJETA_balprato := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_balprato)
	comprada = true

static func gorjeta_balprato() -> int:
	return GORJETA_balprato if comprada else 0
