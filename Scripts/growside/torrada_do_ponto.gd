class_name TorradaDoPonto
extends RefCounted

## Fatia 2692: a torrada do ponto na chapa de lata, lanche do meio da tarde que o dono repartia com a visita

const PRECO_TORRADA := 6925
const GORJETA_TORRADA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TORRADA)
	comprada = true

static func gorjeta_torrada() -> int:
	return GORJETA_TORRADA if comprada else 0
