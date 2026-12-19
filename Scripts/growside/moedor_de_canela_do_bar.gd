class_name MoedorDeCanelaDoBar
extends RefCounted

## Fatia 3862: Moedor de Canela do Bar, O moedor de canela do bar moia a especiaria para as bebidas..

const PRECO_CANELA_3862 := 9525
const GORJETA_CANELA_3862 := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CANELA_3862)
	comprada = true

static func gorjeta_canela_3862() -> int:
	return GORJETA_CANELA_3862 if comprada else 0
