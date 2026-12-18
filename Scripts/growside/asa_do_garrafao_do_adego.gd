class_name AsaDoGarrafaoDoAdego
extends RefCounted

## Fatia 3340: A asa de vidro do garrafa-o do adego, curva onde os dedos do dono gastaram o brilho.

const PRECO_ASAGARRAFAO := 8869
const GORJETA_ASAGARRAFAO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_ASAGARRAFAO)
	comprada = true

static func gorjeta_asagarrafao() -> int:
	return GORJETA_ASAGARRAFAO if comprada else 0
