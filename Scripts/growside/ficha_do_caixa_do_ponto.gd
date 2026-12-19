class_name FichaDoCaixaDoPonto
extends RefCounted

## Fatia 1932: a ficha do caixa do ponto circulava de mão em mão fiado dentro do bairro e a visita que entregava a ficha do caixa do ponto liquidava a dívida com aperto de mão e cada visita rendia prata

const PRECO_fichacaixa := 4645
const GORJETA_fichacaixa := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_fichacaixa)
	comprada = true

static func gorjeta_fichacaixa() -> int:
	return GORJETA_fichacaixa if comprada else 0
