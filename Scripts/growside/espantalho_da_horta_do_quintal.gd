class_name EspantalhoDaHortaDoQuintal
extends RefCounted

## Fatia 1341: o espantalho de camisa velha no meio da horta do quintal assustava o passarinho e a visita que conversava com ele virava piada da casa na hora do café e cada visita rendia prata

const PRECO_ESPANTALHOHORTA := 2872
const GORJETA_ESPANTALHOHORTA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_ESPANTALHOHORTA)
	comprada = true

static func gorjeta_espantalhohorta() -> int:
	return GORJETA_ESPANTALHOHORTA if comprada else 0
