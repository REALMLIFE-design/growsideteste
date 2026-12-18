class_name ChaleiraDaAdega
extends RefCounted

## Fatia 2655: a chaleira da adega que apitava na hora do cafe com leite do Zito, dono da primeira quebrada de galho

const PRECO_CHALEIRA := 6814
const GORJETA_CHALEIRA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CHALEIRA)
	comprada = true

static func gorjeta_chaleira() -> int:
	return GORJETA_CHALEIRA if comprada else 0
