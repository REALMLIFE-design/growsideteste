class_name EstanteDoPonto
extends RefCounted

## Fatia 1742: a estante do ponto organizava o estoque da semana no fundo da loja e a visita que pedia da estante do ponto recebia o pacote do fundo novo e cada visita rendia prata

const PRECO_estante := 4075
const GORJETA_estante := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_estante)
	comprada = true

static func gorjeta_estante() -> int:
	return GORJETA_estante if comprada else 0
