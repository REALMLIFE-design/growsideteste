class_name VasoDoQuintal
extends RefCounted

## Fatia 1776: o vaso do quintal criava o manjericão da cozinha na janela e a visita que colhia do vaso do quintal levava o cheiro verde pro almoço e cada visita rendia prata

const PRECO_vaso := 4177
const GORJETA_vaso := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_vaso)
	comprada = true

static func gorjeta_vaso() -> int:
	return GORJETA_vaso if comprada else 0
