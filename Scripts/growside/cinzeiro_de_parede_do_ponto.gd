class_name CinzeiroDeParedeDoPonto
extends RefCounted

## Fatia 2737: o cinzeiro de parede do ponto guardava as pontas de cigarro dos esperas e a visita que esperava o onibus apoiada no poste ouvia o causo do cobrador e cada visita rendia prata

const PRECO_CINZEIRO := 7060
const GORJETA_CINZEIRO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CINZEIRO)
	comprada = true

static func gorjeta_cinzeiro() -> int:
	return GORJETA_CINZEIRO if comprada else 0
