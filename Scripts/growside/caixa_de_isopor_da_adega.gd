class_name CaixaDeIsoporDaAdega
extends RefCounted

## Fatia 2465: A caixa de isopor da adega, que mantem o chope gelado da porta pra rua e ja foi salvavidas de peixe da pesca do sabado.

const PRECO_caixisopor := 6244
const GORJETA_caixisopor := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_caixisopor)
	comprada = true

static func gorjeta_caixisopor() -> int:
	return GORJETA_caixisopor if comprada else 0
