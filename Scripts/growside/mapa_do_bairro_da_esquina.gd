class_name MapaDoBairroDaEsquina
extends RefCounted

## Fatia 3499: Mapa do bairro, o mapa do bairro na esquina marcava as ruas da vila e guiava a visita em casa.

const PRECO_BAIRRO := 9162
const GORJETA_BAIRRO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BAIRRO)
	comprada = true

static func gorjeta_bairro() -> int:
	return GORJETA_BAIRRO if comprada else 0
