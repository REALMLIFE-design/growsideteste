class_name CuscuzeiroDaAdega
extends RefCounted

## Fatia 1455: o cuscuzeiro de alumínio na adega apitava às seis da manhã e a visita que ouvia o apito entrava na hora exata do cuscuz quente e cada visita rendia prata

const PRECO_cuscuzeiro := 3214
const GORJETA_cuscuzeiro := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_cuscuzeiro)
	comprada = true

static func gorjeta_cuscuzeiro() -> int:
	return GORJETA_cuscuzeiro if comprada else 0
