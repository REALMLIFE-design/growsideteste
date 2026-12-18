class_name PipaDeCachacaDaAdega
extends RefCounted

## Fatia 2045: a pipa de cachaca da adega desceu a dose da curtição com a madeira curtida de sempre e o fregues que pediu a dose da pipa de cachaca da adega e cada visita rendia prata

const PRECO_PIPACACHACA := 4984
const GORJETA_PIPACACHACA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PIPACACHACA)
	comprada = true

static func gorjeta_pipacachaca() -> int:
	return GORJETA_PIPACACHACA if comprada else 0
