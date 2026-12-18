class_name JanelaDeMadeiraDaAdega
extends RefCounted

## Fatia 1505: a janela de madeira range na adega desde a fundação e a visita que abre a janela range o marco e ouve o vento da serra entrar junto e cada visita rendia prata

const PRECO_janelamadeira := 3364
const GORJETA_janelamadeira := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_janelamadeira)
	comprada = true

static func gorjeta_janelamadeira() -> int:
	return GORJETA_janelamadeira if comprada else 0
