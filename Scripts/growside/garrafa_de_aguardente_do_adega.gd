class_name GarrafaDeAguardenteDoAdega
extends RefCounted

## Fatia 3478: Garrafa de aguardente, a garrafa de aguardente na adega guardava a bebida da roda e aquecia a conversa.

const PRECO_AGUARDENTE := 9141
const GORJETA_AGUARDENTE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_AGUARDENTE)
	comprada = true

static func gorjeta_aguardente() -> int:
	return GORJETA_AGUARDENTE if comprada else 0
