class_name QuadroDeCobrancaDoBar
extends RefCounted

## Fatia 2503: O quadro de cobranca de giz do bar, onde o fiado de cada fregues fica escrito ate o dia do pagamento, sem excecao.

const PRECO_quadcobranca := 6358
const GORJETA_quadcobranca := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_quadcobranca)
	comprada = true

static func gorjeta_quadcobranca() -> int:
	return GORJETA_quadcobranca if comprada else 0
