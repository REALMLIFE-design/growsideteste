class_name CriadeiraDeGalinhaDoQuintal
extends RefCounted

## Fatia 2541: A criadeira de galinha do quintal, de caixa e lampada, onde nascem os pinto que viramANELA do bairro.

const PRECO_crigalin := 6472
const GORJETA_crigalin := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_crigalin)
	comprada = true

static func gorjeta_crigalin() -> int:
	return GORJETA_crigalin if comprada else 0
