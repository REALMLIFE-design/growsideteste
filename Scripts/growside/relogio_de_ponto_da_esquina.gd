class_name RelogioDePontoDaEsquina
extends RefCounted

## Fatia 2414: O relogio velho da fachada da antiga fabriqueta, parado as 4 e 20, que a vizinhanca jura que marca a hora certa uma vez por dia.

const PRECO_relogponto := 6091
const GORJETA_relogponto := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_relogponto)
	comprada = true

static func gorjeta_relogponto() -> int:
	return GORJETA_relogponto if comprada else 0
