class_name PedraDaPortaDoAdego
extends RefCounted

## Fatia 2975: a pedra da porta do adego redonda de rio segurava a porta aberta no vento da tarde e a visita que atravessou pela pedra da porta entrou achando a casa aberta pra ele e cada visita rendia prata

const PRECO_PEDRAPORTA := 7774
const GORJETA_PEDRAPORTA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PEDRAPORTA)
	comprada = true

static func gorjeta_pedraporta() -> int:
	return GORJETA_PEDRAPORTA if comprada else 0
