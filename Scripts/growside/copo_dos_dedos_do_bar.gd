class_name CopoDosDedosDoBar
extends RefCounted

## Fatia 2918: o copo dos dedos do bar de vidro grosso tinha as marcas de mao do tempo e a visita que ergueu o copo dos dedos brindou com a roda da tarde e cada visita rendia prata

const PRECO_COPODEDOS := 7603
const GORJETA_COPODEDOS := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_COPODEDOS)
	comprada = true

static func gorjeta_copodedos() -> int:
	return GORJETA_COPODEDOS if comprada else 0
