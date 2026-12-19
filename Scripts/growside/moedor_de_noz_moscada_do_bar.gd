class_name MoedorDeNozMoscadaDoBar
extends RefCounted

## Fatia 3892: Moedor de Noz Moscada do Bar, A noz moscada era moida para as bebidas do bar..

const PRECO_NOZ_MOSCADA := 9555
const GORJETA_NOZ_MOSCADA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_NOZ_MOSCADA)
	comprada = true

static func gorjeta_noz_moscada() -> int:
	return GORJETA_NOZ_MOSCADA if comprada else 0
