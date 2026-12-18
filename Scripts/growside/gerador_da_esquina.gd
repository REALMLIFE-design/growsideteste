class_name GeradorDaEsquina
extends RefCounted

## Fatia 2639: o gerador velho da esquina que o comercio da vila ligava na hora do apagao e virava ponto de luz e conversa

const PRECO_GERADOR := 6766
const GORJETA_GERADOR := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_GERADOR)
	comprada = true

static func gorjeta_gerador() -> int:
	return GORJETA_GERADOR if comprada else 0
