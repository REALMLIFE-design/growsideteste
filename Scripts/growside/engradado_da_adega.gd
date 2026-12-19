class_name EngradadoDaAdega
extends RefCounted

## Fatia 1630: o engradado da adega carregava a dúzia de garrafa cheia do depósito pro balcão e o fregues que pedia o engradado levava a semana inteira de dose e cada visita rendia prata

const PRECO_engradado := 3739
const GORJETA_engradado := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_engradado)
	comprada = true

static func gorjeta_engradado() -> int:
	return GORJETA_engradado if comprada else 0
