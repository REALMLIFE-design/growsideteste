class_name MoedorDeMilhoDoBar
extends RefCounted

## Fatia 4042: Moedor de Milho do Bar, O milho era moido para as bebidas do bar..

const PRECO_MILHO_MOEDOR := 9705
const GORJETA_MILHO_MOEDOR := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_MILHO_MOEDOR)
	comprada = true

static func gorjeta_milho_moedor() -> int:
	return GORJETA_MILHO_MOEDOR if comprada else 0
