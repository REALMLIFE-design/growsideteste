extends RefCounted
class_name MeguinhaDoOleo

## Fatia 833: cada visita rende +R$11
## a meguinha que o dono espremia e jogava a ultima gota no motor

const PRECO_MEGUINHA := 1357
const GORJETA_MEGUINHA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_MEGUINHA):
		return false
	comprada = true
	return true

static func gorjeta_meguinha() -> int:
	if comprada:
		return GORJETA_MEGUINHA
	return 0
