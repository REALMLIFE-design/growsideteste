class_name CopoDeRequeijaoDoBar
extends RefCounted

## Fatia 2698: o copo de requeijao do bar virava a cachaca de sempre e a visita que puxava o copo do fundo da geladeira ja puxava assunto junto e cada visita rendia prata

const PRECO_COPOREQUEIJAO := 6943
const GORJETA_COPOREQUEIJAO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_COPOREQUEIJAO)
	comprada = true

static func gorjeta_coporequeijao() -> int:
	return GORJETA_COPOREQUEIJAO if comprada else 0
