class_name CadeadoDoBaileDoAdega
extends RefCounted

## Fatia 3570: Cadeado do Baile da Adega, O cadeado do baile da adega travava o salon antes da filarmonica comecar..

const PRECO_BAILE := 9233
const GORJETA_BAILE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BAILE)
	comprada = true

static func gorjeta_baile() -> int:
	return GORJETA_BAILE if comprada else 0
