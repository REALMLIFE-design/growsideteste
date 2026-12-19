class_name ToldoDoQuintal
extends RefCounted

## Fatia 2646: o toldo de lona do quintal, protegia a mesa de domingo da chuva que chegava sem avisar

const PRECO_TOLDO := 6787
const GORJETA_TOLDO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TOLDO)
	comprada = true

static func gorjeta_toldo() -> int:
	return GORJETA_TOLDO if comprada else 0
