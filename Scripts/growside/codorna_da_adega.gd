class_name CodornaDaAdega
extends RefCounted

## Fatia 1870: a codorna da adega chegava em conserva no pote de vidro da prateleira e o fregues que provava a codorna da adega pedia a dose branca pra lavar e cada visita rendia prata

const PRECO_codorna := 4459
const GORJETA_codorna := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_codorna)
	comprada = true

static func gorjeta_codorna() -> int:
	return GORJETA_codorna if comprada else 0
