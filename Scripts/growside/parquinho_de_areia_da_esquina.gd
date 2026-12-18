class_name ParquinhoDeAreiaDaEsquina
extends RefCounted

## Fatia 2484: O parquinho de areia da esquina, feito de pneu e areia de obra, onde cresceram tres geracoes de crianca da rua.

const PRECO_parareia := 6301
const GORJETA_parareia := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_parareia)
	comprada = true

static func gorjeta_parareia() -> int:
	return GORJETA_parareia if comprada else 0
