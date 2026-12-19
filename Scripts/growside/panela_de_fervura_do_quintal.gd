class_name PanelaDeFervuraDoQuintal
extends RefCounted

## Fatia 3838: Panela de Fervura do Quintal, A panela de fervura do quintal fervia a agua para o cha da visita..

const PRECO_FERVURA := 9501
const GORJETA_FERVURA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_FERVURA)
	comprada = true

static func gorjeta_fervura() -> int:
	return GORJETA_FERVURA if comprada else 0
