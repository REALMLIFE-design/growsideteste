class_name CaixoteDeLeiteDoPonto
extends RefCounted

## Fatia 3609: Caixote de Leite do Ponto, O caixote de leite do ponto de venda mantinha as garrafas geladas para o passageiro..

const PRECO_LEITE := 9272
const GORJETA_LEITE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_LEITE)
	comprada = true

static func gorjeta_leite() -> int:
	return GORJETA_LEITE if comprada else 0
