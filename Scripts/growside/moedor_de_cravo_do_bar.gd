class_name MoedorDeCravoDoBar
extends RefCounted

## Fatia 3902: Moedor de Cravo do Bar, A cravo era moido para as bebidas do bar..

const PRECO_CRAVO_3902 := 9565
const GORJETA_CRAVO_3902 := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CRAVO_3902)
	comprada = true

static func gorjeta_cravo_3902() -> int:
	return GORJETA_CRAVO_3902 if comprada else 0
