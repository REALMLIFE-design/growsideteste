class_name CaixaDeCharutosDaAdega
extends RefCounted

## Fatia 1550: a caixa de charutos da adega esperava a comemoração do compadre e o fregues que acendia o charuto contava a estória do ano e cada visita rendia prata

const PRECO_charutos := 3499
const GORJETA_charutos := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_charutos)
	comprada = true

static func gorjeta_charutos() -> int:
	return GORJETA_charutos if comprada else 0
