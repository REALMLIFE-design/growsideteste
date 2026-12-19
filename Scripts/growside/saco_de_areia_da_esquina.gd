class_name SacoDeAreiaDaEsquina
extends RefCounted

## Fatia 3433: Saco de areia, o saco de areia na esquina segurava a barricada da blitz e avisava a rua.

const PRECO_SACOAREIA := 9096
const GORJETA_SACOAREIA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_SACOAREIA)
	comprada = true

static func gorjeta_sacoareia() -> int:
	return GORJETA_SACOAREIA if comprada else 0
