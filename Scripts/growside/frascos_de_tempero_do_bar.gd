class_name FrascosDeTemperoDoBar
extends RefCounted

## Fatia 3427: Frascos de tempero, os frascos de tempero no bar deixavam a roda com cheiro de cozinha de vovo.

const PRECO_FRASCOSTEMPERO := 9090
const GORJETA_FRASCOSTEMPERO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_FRASCOSTEMPERO)
	comprada = true

static func gorjeta_frascostempero() -> int:
	return GORJETA_FRASCOSTEMPERO if comprada else 0
