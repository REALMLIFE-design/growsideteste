class_name LanternaDoSalaoDoAdega
extends RefCounted

## Fatia 3583: Lanterna do Salao da Adega, A lanterna do salao da adega iluminava a degustacao ate a ultima garrafa..

const PRECO_LUZ := 9246
const GORJETA_LUZ := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_LUZ)
	comprada = true

static func gorjeta_luz() -> int:
	return GORJETA_LUZ if comprada else 0
