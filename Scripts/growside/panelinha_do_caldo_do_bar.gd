class_name PanelinhaDoCaldoDoBar
extends RefCounted

## Fatia 3213: panelinha de fundo grosso que nunca deixa o caldo queimar

const PRECO_PANELINHACALDO := 8488
const GORJETA_PANELINHACALDO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PANELINHACALDO)
	comprada = true

static func gorjeta_panelinhacaldo() -> int:
	return GORJETA_PANELINHACALDO if comprada else 0
