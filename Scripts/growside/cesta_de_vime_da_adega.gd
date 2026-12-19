class_name CestaDeVimeDaAdega
extends RefCounted

## Fatia 2420: A cesta de vime junto ao balcao da adega, que sai cheia de garrafas e petiscos para os piqueniques do domingo no campinho.

const PRECO_cestavime := 6109
const GORJETA_cestavime := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_cestavime)
	comprada = true

static func gorjeta_cestavime() -> int:
	return GORJETA_cestavime if comprada else 0
