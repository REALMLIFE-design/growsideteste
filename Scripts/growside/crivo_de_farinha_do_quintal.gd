class_name CrivoDeFarinhaDoQuintal
extends RefCounted

## Fatia 3853: Crivo de Farinha do Quintal, O crivo de farinha do quintal preparava a massa com cuidado..

const PRECO_FARINHA_PENEIRA := 9516
const GORJETA_FARINHA_PENEIRA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_FARINHA_PENEIRA)
	comprada = true

static func gorjeta_farinha_peneira() -> int:
	return GORJETA_FARINHA_PENEIRA if comprada else 0
