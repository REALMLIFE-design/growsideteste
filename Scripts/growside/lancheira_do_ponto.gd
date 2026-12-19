class_name LancheiraDoPonto
extends RefCounted

## Fatia 3579: Lancheira do Ponto, A lancheira do ponto de venda guardava o lanche da visita para o caminho de volta..

const PRECO_LANCHE := 9242
const GORJETA_LANCHE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_LANCHE)
	comprada = true

static func gorjeta_lanche() -> int:
	return GORJETA_LANCHE if comprada else 0
