class_name CanteiroDoQuintal
extends RefCounted

## Fatia 1796: o canteiro do quintal florescia na borda do muro do fundo e a visita que cortava do canteiro do quintal levava o buquê pra cozinha e cada visita rendia prata

const PRECO_canteiro := 4237
const GORJETA_canteiro := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_canteiro)
	comprada = true

static func gorjeta_canteiro() -> int:
	return GORJETA_canteiro if comprada else 0
