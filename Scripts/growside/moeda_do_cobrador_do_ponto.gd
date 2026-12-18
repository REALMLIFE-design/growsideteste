class_name MoedaDoCobradorDoPonto
extends RefCounted

## Fatia 3112: a moeda do cobrador do ponto de borda gasta rocou no assoalho da van até a curva e a visita que achou a moeda do cobrador devolveu na palma da mão e cada visita rendia prata

const PRECO_MOEDACOBRADOR := 8185
const GORJETA_MOEDACOBRADOR := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_MOEDACOBRADOR)
	comprada = true

static func gorjeta_moedacobrador() -> int:
	return GORJETA_MOEDACOBRADOR if comprada else 0
