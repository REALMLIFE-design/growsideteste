class_name MoedorDeAveiaDoBar
extends RefCounted

## Fatia 4052: Moedor de Aveia do Bar, A aveia era moida para as bebidas do bar..

const PRECO_AVEIA_MOEDOR := 9715
const GORJETA_AVEIA_MOEDOR := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_AVEIA_MOEDOR)
	comprada = true

static func gorjeta_aveia_moedor() -> int:
	return GORJETA_AVEIA_MOEDOR if comprada else 0
