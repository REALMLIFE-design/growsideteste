class_name PimentinhaDoCaldoDoBar
extends RefCounted

## Fatia 3233: pimentinha do vaso da janela que o tio colhe pro caldo de domingo

const PRECO_PIMENTINHACALDO := 8548
const GORJETA_PIMENTINHACALDO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PIMENTINHACALDO)
	comprada = true

static func gorjeta_pimentinhacaldo() -> int:
	return GORJETA_PIMENTINHACALDO if comprada else 0
