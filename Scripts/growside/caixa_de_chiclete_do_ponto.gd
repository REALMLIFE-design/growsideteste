class_name CaixaDeChicleteDoPonto
extends RefCounted

## Fatia 2567: A caixa de chiclete do ponto, de gaveta que corre com moeda, que ja pagou coleguinha e briga de crianca.

const PRECO_caixchicle := 6550
const GORJETA_caixchicle := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_caixchicle)
	comprada = true

static func gorjeta_caixchicle() -> int:
	return GORJETA_caixchicle if comprada else 0
