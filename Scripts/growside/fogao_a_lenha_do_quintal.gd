class_name FogãoALenhaDoQuintal
extends RefCounted

## Fatia 1416: o fogão a lenha no canto do quintal assava o pão da manhã de domingo e a visita que sentava no banquinho do lado do fogo nunca mais queria o inverno da cidade e cada visita rendia prata

const PRECO_FOGAOLENHA := 3097
const GORJETA_FOGAOLENHA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_FOGAOLENHA)
	comprada = true

static func gorjeta_fogaolenha() -> int:
	return GORJETA_FOGAOLENHA if comprada else 0
