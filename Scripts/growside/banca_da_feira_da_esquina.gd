class_name BancaDaFeiraDaEsquina
extends RefCounted

## Fatia 1464: a banca da feira na esquina montava todo domingo e a visita que comprava o abacaxi da banca já levava o papo do feirante de brinde e cada visita rendia prata

const PRECO_bancafeira := 3241
const GORJETA_bancafeira := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_bancafeira)
	comprada = true

static func gorjeta_bancafeira() -> int:
	return GORJETA_bancafeira if comprada else 0
