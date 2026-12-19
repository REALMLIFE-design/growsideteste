class_name MoedorDeQuinoaDoBar
extends RefCounted

## Fatia 4062: Moedor de Quinoa do Bar, A quinoa era moida para as bebidas do bar..

const PRECO_QUINOA_MOEDOR := 9725
const GORJETA_QUINOA_MOEDOR := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_QUINOA_MOEDOR)
	comprada = true

static func gorjeta_quinoa_moedor() -> int:
	return GORJETA_QUINOA_MOEDOR if comprada else 0
