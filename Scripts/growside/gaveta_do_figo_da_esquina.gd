class_name GavetaDoFigoDaEsquina
extends RefCounted

## Fatia 3254: gaveta da carroca onde o figo dorme coberto de saco

const PRECO_GAVETAFIGO := 8611
const GORJETA_GAVETAFIGO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_GAVETAFIGO)
	comprada = true

static func gorjeta_gavetafigo() -> int:
	return GORJETA_GAVETAFIGO if comprada else 0
