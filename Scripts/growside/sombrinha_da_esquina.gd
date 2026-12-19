class_name SombrinhaDaEsquina
extends RefCounted

## Fatia 3680: Sombrinha da Esquina, A sombrinha da esquina protegia a banca do sol forte..

const PRECO_SOMBRA := 9343
const GORJETA_SOMBRA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_SOMBRA)
	comprada = true

static func gorjeta_sombra() -> int:
	return GORJETA_SOMBRA if comprada else 0
