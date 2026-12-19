class_name PanelinhaDoChaDoBar
extends RefCounted

## Fatia 3450: Panelinha de cha, a panelinha de cha no bar esquentava o cha da roda e alongava a conversa.

const PRECO_CHA := 9113
const GORJETA_CHA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CHA)
	comprada = true

static func gorjeta_cha() -> int:
	return GORJETA_CHA if comprada else 0
