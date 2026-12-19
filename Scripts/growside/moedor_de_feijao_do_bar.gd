class_name MoedorDeFeijaoDoBar
extends RefCounted

## Fatia 4022: Moedor de Feijao do Bar, O feijao era moido para as bebidas do bar..

const PRECO_FEIJAO_MOEDOR := 9685
const GORJETA_FEIJAO_MOEDOR := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_FEIJAO_MOEDOR)
	comprada = true

static func gorjeta_feijao_moedor() -> int:
	return GORJETA_FEIJAO_MOEDOR if comprada else 0
