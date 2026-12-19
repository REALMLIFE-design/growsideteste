class_name EstilingueDoQuintal
extends RefCounted

## Fatia 2681: o estilingue do quintal pendurado no prego do varal, feudo dos meninos sobre os cocos do quintal do vizinho

const PRECO_ESTILINGUE := 6892
const GORJETA_ESTILINGUE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_ESTILINGUE)
	comprada = true

static func gorjeta_estilingue() -> int:
	return GORJETA_ESTILINGUE if comprada else 0
