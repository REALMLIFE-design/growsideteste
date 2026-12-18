class_name MoedaDoPonto
extends RefCounted

## Fatia 1687: a moeda do ponto girava na lata do troco atrás do balcão e a visita que ouvia a moeda do ponto cantar saía com o troco certo e cada visita rendia prata

const PRECO_moeda := 3910
const GORJETA_moeda := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_moeda)
	comprada = true

static func gorjeta_moeda() -> int:
	return GORJETA_moeda if comprada else 0
