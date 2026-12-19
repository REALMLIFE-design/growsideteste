class_name PeneiraDoFareloDoForno
extends RefCounted

## Fatia 3472: Peneira do farelo do forno, a peneira de farelo perto do forno polvilhava o pao e perfumava a cozinha.

const PRECO_FARELOFORNO := 9135
const GORJETA_FARELOFORNO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_FARELOFORNO)
	comprada = true

static func gorjeta_fareloforno() -> int:
	return GORJETA_FARELOFORNO if comprada else 0
