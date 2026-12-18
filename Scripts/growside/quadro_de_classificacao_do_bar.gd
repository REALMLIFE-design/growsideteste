class_name QuadroDeClassificaçãoDoBar
extends RefCounted

## Fatia 1393: o quadro de classificação na parede do bar anotava o campeão do dominó do mês e a visita que subia no quadro ganhava a foto pendurada emoldurada e cada visita rendia prata

const PRECO_CLASSIFICACAO := 3028
const GORJETA_CLASSIFICACAO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CLASSIFICACAO)
	comprada = true

static func gorjeta_classificacao() -> int:
	return GORJETA_CLASSIFICACAO if comprada else 0
