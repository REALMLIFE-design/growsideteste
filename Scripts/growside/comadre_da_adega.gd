class_name ComadreDaAdega
extends RefCounted

## Fatia 2585: A comadre da adega, de cabo de pau quebrado e emendado, que trabalha o fogao desde o alvor do negocio.

const PRECO_comadre := 6604
const GORJETA_comadre := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_comadre)
	comprada = true

static func gorjeta_comadre() -> int:
	return GORJETA_comadre if comprada else 0
