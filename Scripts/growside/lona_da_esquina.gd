class_name LonaDaEsquina
extends RefCounted

## Fatia 3710: Lona da Esquina, A lona da esquina protegia a banca do sol e da chuva..

const PRECO_SOMBRA := 9373
const GORJETA_SOMBRA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_SOMBRA)
	comprada = true

static func gorjeta_sombra() -> int:
	return GORJETA_SOMBRA if comprada else 0
