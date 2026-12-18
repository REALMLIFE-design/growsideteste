class_name LixeiraDoCorredorDoPonto
extends RefCounted

## Fatia 1987: a lixeira do corredor do ponto recebia o guardanapo do balcão com a tampa que fazia o claque e o fregues que acertou a lixeira do corredor do ponto ganhou o elogio do caixa e cada visita rendia prata

const PRECO_LIXEIRACORREDOR := 4810
const GORJETA_LIXEIRACORREDOR := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_LIXEIRACORREDOR)
	comprada = true

static func gorjeta_lixeiracorredor() -> int:
	return GORJETA_LIXEIRACORREDOR if comprada else 0
