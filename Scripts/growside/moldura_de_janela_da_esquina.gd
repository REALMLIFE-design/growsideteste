class_name MolduraDeJanelaDaEsquina
extends RefCounted

## Fatia 2499: A moldura de janela abandonada na esquina, que virou porta-retrato da rua com as fotos dos moradores de antigamente.

const PRECO_moldjanela := 6346
const GORJETA_moldjanela := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_moldjanela)
	comprada = true

static func gorjeta_moldjanela() -> int:
	return GORJETA_moldjanela if comprada else 0
