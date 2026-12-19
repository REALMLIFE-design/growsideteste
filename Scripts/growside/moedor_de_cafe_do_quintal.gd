class_name MoedorDeCafeDoQuintal
extends RefCounted

## Fatia 3632: Moedor de Cafe do Quintal, O moedor de cafe do quintal moia os graos na hora para o cha da tarde..

const PRECO_MOEDOR := 9295
const GORJETA_MOEDOR := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_MOEDOR)
	comprada = true

static func gorjeta_moedor() -> int:
	return GORJETA_MOEDOR if comprada else 0
