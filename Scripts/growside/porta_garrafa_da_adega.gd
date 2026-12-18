class_name PortaGarrafaDaAdega
extends RefCounted

## Fatia 2435: O porta-garrafa de ripas na entrada da adega, onde as compras de volta ficam de boca pra cima esperando a semana virar.

const PRECO_portagarr := 6154
const GORJETA_portagarr := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_portagarr)
	comprada = true

static func gorjeta_portagarr() -> int:
	return GORJETA_portagarr if comprada else 0
