class_name CebolaDoCaldoDoBar
extends RefCounted

## Fatia 3298: Cebola branca ralada no fundo da panela do caldo do bar, base do sabor que nao pode faltar.

const PRECO_CEBOLACALDO := 8743
const GORJETA_CEBOLACALDO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CEBOLACALDO)
	comprada = true

static func gorjeta_cebolacaldo() -> int:
	return GORJETA_CEBOLACALDO if comprada else 0
