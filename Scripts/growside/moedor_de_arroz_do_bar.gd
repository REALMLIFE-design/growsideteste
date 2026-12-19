class_name MoedorDeArrozDoBar
extends RefCounted

## Fatia 4012: Moedor de Arroz do Bar, O arroz era moido para as bebidas do bar..

const PRECO_ARROZ_MOEDOR := 9675
const GORJETA_ARROZ_MOEDOR := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_ARROZ_MOEDOR)
	comprada = true

static func gorjeta_arroz_moedor() -> int:
	return GORJETA_ARROZ_MOEDOR if comprada else 0
