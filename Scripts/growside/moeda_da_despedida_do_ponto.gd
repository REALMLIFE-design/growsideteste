class_name MoedaDaDespedidaDoPonto
extends RefCounted

## Fatia 2912: a moeda da despedida do ponto ficava com quem desia da van no fim da linha e a visita que ganhou a moeda da despedida voltou no outro dia pelo Reencontro e cada visita rendia prata

const PRECO_MOEDADESPEDIDA := 7585
const GORJETA_MOEDADESPEDIDA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_MOEDADESPEDIDA)
	comprada = true

static func gorjeta_moedadespedida() -> int:
	return GORJETA_MOEDADESPEDIDA if comprada else 0
