class_name PratoDeBordaDaEsquina
extends RefCounted

## Fatia 2874: o prato de borda da esquina de louza pintada servia o petisco da banca no balcao da feira e a visita que comia no prato de borda levava a receita da borda crocante e cada visita rendia prata

const PRECO_PRATOBORDA := 7471
const GORJETA_PRATOBORDA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PRATOBORDA)
	comprada = true

static func gorjeta_pratoborda() -> int:
	return GORJETA_PRATOBORDA if comprada else 0
