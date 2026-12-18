class_name CapoeiraDasGalinhasDoQuintal
extends RefCounted

## Fatia 2466: A capoeira das galinhas no fundo do quintal, consertada com tela de sobra e porta de vergalhao que range manha a dia.

const PRECO_capgalinhas := 6247
const GORJETA_capgalinhas := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_capgalinhas)
	comprada = true

static func gorjeta_capgalinhas() -> int:
	return GORJETA_capgalinhas if comprada else 0
