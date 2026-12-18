class_name BanquetaDoBarrilDoAdego
extends RefCounted

## Fatia 3230: banqueta de três pernas que deixa o barril na altura da torneira

const PRECO_BANQUETABARRIL := 8539
const GORJETA_BANQUETABARRIL := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BANQUETABARRIL)
	comprada = true

static func gorjeta_banquetabarril() -> int:
	return GORJETA_BANQUETABARRIL if comprada else 0
