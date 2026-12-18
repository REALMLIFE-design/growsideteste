class_name CaixaDeDocesDoPonto
extends RefCounted

## Fatia 2292: caixa de doces que acalentava a crianca e cada visita rendia prata

const PRECO_CADOCE := 5725
const GORJETA_CADOCE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CADOCE)
	comprada = true

static func gorjeta_cadoce() -> int:
	return GORJETA_CADOCE if comprada else 0
