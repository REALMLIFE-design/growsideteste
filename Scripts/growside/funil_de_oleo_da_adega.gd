class_name FunilDeOleoDaAdega
extends RefCounted

## Fatia 2460: O funil de lata da adega, que ja encheu garrafa de oleo a vida inteira e hoje e a ferramenta oficial de trasfega do dono.

const PRECO_funoleo := 6229
const GORJETA_funoleo := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_funoleo)
	comprada = true

static func gorjeta_funoleo() -> int:
	return GORJETA_funoleo if comprada else 0
