class_name TrempedeDaAdega
extends RefCounted

## Fatia 2680: o trempede da adega de tres pedras no patio, fogao de fora onde esquentavam as broas da festa

const PRECO_TREMPEDE := 6889
const GORJETA_TREMPEDE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TREMPEDE)
	comprada = true

static func gorjeta_trempede() -> int:
	return GORJETA_TREMPEDE if comprada else 0
