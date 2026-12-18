class_name PastelDeFeiraDoBar
extends RefCounted

## Fatia 1888: o pastel de feira do bar chegava quente no saco de papel da feira de domingo e o fregues que mordia o pastel de feira do bar queimava a língua sem se importar e cada visita rendia prata

const PRECO_pastelfeira := 4513
const GORJETA_pastelfeira := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_pastelfeira)
	comprada = true

static func gorjeta_pastelfeira() -> int:
	return GORJETA_pastelfeira if comprada else 0
