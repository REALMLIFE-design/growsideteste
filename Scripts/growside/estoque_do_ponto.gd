class_name EstoqueDoPonto
extends RefCounted

## Fatia 3706: Estoque do Ponto, O estoque do ponto de venda guardava os suprimentos da plataforma..

const PRECO_ESTOQUE := 9369
const GORJETA_ESTOQUE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_ESTOQUE)
	comprada = true

static func gorjeta_estoque() -> int:
	return GORJETA_ESTOQUE if comprada else 0
