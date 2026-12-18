class_name LampiaoDeQueroseneDoQuintal
extends RefCounted

## Fatia 1306: o lampião de querosene no poste do quintal acendia ao anoitecer e a visita que chegava tarde achava a porta acesa e o café pronto e cada visita rendia prata

const PRECO_LAMPIAO := 2767
const GORJETA_LAMPIAO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_LAMPIAO)
	comprada = true

static func gorjeta_lampiao() -> int:
	return GORJETA_LAMPIAO if comprada else 0
