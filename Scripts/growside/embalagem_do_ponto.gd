class_name EmbalagemDoPonto
extends RefCounted

## Fatia 1777: a embalagem do ponto caprichava o papel de seda na caixa e a visita que saía com a embalagem do ponto já voltava com o presente do outro e cada visita rendia prata

const PRECO_embalagem := 4180
const GORJETA_embalagem := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_embalagem)
	comprada = true

static func gorjeta_embalagem() -> int:
	return GORJETA_embalagem if comprada else 0
