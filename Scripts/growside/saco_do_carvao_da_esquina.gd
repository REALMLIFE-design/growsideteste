class_name SacoDoCarvaoDaEsquina
extends RefCounted

## Fatia 3413: Saco do carvão, o saco de carvão na esquina acendia o churrasco da noite e o cheiro corria a rua.

const PRECO_SACOCARVAO := 9076
const GORJETA_SACOCARVAO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_SACOCARVAO)
	comprada = true

static func gorjeta_sacocarvao() -> int:
	return GORJETA_SACOCARVAO if comprada else 0
