class_name BatataDoCaldoDoBar
extends RefCounted

## Fatia 3363: Batata inglesa cozida no caldo do bar, pedaco que desmancha e deixa o prato cremoso sem creme.

const PRECO_BATATACALDO := 8938
const GORJETA_BATATACALDO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BATATACALDO)
	comprada = true

static func gorjeta_batatacaldo() -> int:
	return GORJETA_BATATACALDO if comprada else 0
