class_name BalaDeCobreDaAdega
extends RefCounted

## Fatia 2410: A bala de cobre polida no fundo da adega, heranca do avo, que ainda serve para vedar o barril mais velho da casa.

const PRECO_balacobre := 6079
const GORJETA_balacobre := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_balacobre)
	comprada = true

static func gorjeta_balacobre() -> int:
	return GORJETA_balacobre if comprada else 0
