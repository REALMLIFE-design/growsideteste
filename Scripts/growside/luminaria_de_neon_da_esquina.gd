class_name LuminariaDeNeonDaEsquina
extends RefCounted

## Fatia 2434: A luminaria de neon herdada do antigo fliperama, que pisca uma letra so e virou ponto de encontro oficial da esquina.

const PRECO_lumineon := 6151
const GORJETA_lumineon := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_lumineon)
	comprada = true

static func gorjeta_lumineon() -> int:
	return GORJETA_lumineon if comprada else 0
