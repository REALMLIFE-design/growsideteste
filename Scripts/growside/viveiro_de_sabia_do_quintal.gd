class_name ViveiroDeSabiaDoQuintal
extends RefCounted

## Fatia 2056: o viveiro de sabia do quintal ensinou o canto da manhã com a tela remendada de sempre e a visita que silvou junto do viveiro de sabia do quintal e cada visita rendia prata

const PRECO_VIVEIROSABIA := 5017
const GORJETA_VIVEIROSABIA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_VIVEIROSABIA)
	comprada = true

static func gorjeta_viveirosabia() -> int:
	return GORJETA_VIVEIROSABIA if comprada else 0
