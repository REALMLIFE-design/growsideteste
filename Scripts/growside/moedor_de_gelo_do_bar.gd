class_name MoedorDeGeloDoBar
extends RefCounted

## Fatia 2278: moedor de gelo que ralava o gelo da casquinha e cada visita rendia prata

const PRECO_MOEDORGELO := 5683
const GORJETA_MOEDORGELO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_MOEDORGELO)
	comprada = true

static func gorjeta_moedorgelo() -> int:
	return GORJETA_MOEDORGELO if comprada else 0
