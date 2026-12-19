class_name TabelaDePreçosDoPonto
extends RefCounted

## Fatia 1582: a tabela de preços do ponto esclarecia o valor de cada mercadoria da casa e a visita que lia a tabela fechava a compra sem tatear o troco e cada visita rendia prata

const PRECO_precos := 3595
const GORJETA_precos := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_precos)
	comprada = true

static func gorjeta_precos() -> int:
	return GORJETA_precos if comprada else 0
