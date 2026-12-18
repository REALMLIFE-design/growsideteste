class_name GuardanapoDoCaldoDoBar
extends RefCounted

## Fatia 2973: o guardanapo do caldo do bar de papel de pãozeiro servia pra limpar o bigode da sopa e a visita que pediu mais um guardanapo do caldo tava sorrindo com a barriga cheia e cada visita rendia prata

const PRECO_GUARDANAPOCALDO := 7768
const GORJETA_GUARDANAPOCALDO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_GUARDANAPOCALDO)
	comprada = true

static func gorjeta_guardanapocaldo() -> int:
	return GORJETA_GUARDANAPOCALDO if comprada else 0
