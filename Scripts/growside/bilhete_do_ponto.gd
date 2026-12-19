class_name BilheteDoPonto
extends RefCounted

## Fatia 1702: o bilhete do ponto sorteava o brinde da semana na gaveta do caixa e a visita que tirava o bilhete do ponto saía com o prêmio da loja e cada visita rendia prata

const PRECO_bilhete := 3955
const GORJETA_bilhete := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_bilhete)
	comprada = true

static func gorjeta_bilhete() -> int:
	return GORJETA_bilhete if comprada else 0
