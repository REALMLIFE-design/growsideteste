class_name PuxadorDeGeladeiraDoBar
extends RefCounted

## Fatia 2408: O puxador de latao gasto pelo uso, que range de um jeito que a freguesia inteira reconhece antes mesmo da tampa da geladeira abrir.

const PRECO_puxgelad := 6073
const GORJETA_puxgelad := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_puxgelad)
	comprada = true

static func gorjeta_puxgelad() -> int:
	return GORJETA_puxgelad if comprada else 0
