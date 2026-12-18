class_name BoneDoCobradorDoPonto
extends RefCounted

## Fatia 3007: o bone do cobrador do ponto de aba torta era a aba da linha inteira e a visita que emprestou o bone do cobrador ficou meio dia na porta da van cobrando o reveio e cada visita rendia prata

const PRECO_BONECOBRADOR := 7870
const GORJETA_BONECOBRADOR := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BONECOBRADOR)
	comprada = true

static func gorjeta_bonecobrador() -> int:
	return GORJETA_BONECOBRADOR if comprada else 0
