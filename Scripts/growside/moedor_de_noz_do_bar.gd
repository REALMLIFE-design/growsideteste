class_name MoedorDeNozDoBar
extends RefCounted

## Fatia 3952: Moedor de Noz do Bar, A noz era moida para as bebidas do bar..

const PRECO_NOZ_MOEDOR := 9615
const GORJETA_NOZ_MOEDOR := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_NOZ_MOEDOR)
	comprada = true

static func gorjeta_noz_moedor() -> int:
	return GORJETA_NOZ_MOEDOR if comprada else 0
