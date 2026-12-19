class_name PeneiraDeErvasDoQuintal
extends RefCounted

## Fatia 3928: Peneira de Ervas do Quintal, A peneira de ervas do quintal separava as folhas da dona..

const PRECO_ERVAS_PENEIRA := 9591
const GORJETA_ERVAS_PENEIRA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_ERVAS_PENEIRA)
	comprada = true

static func gorjeta_ervas_peneira() -> int:
	return GORJETA_ERVAS_PENEIRA if comprada else 0
