class_name TermostatoDeVinhosDoAdega
extends RefCounted

## Fatia 3916: Termostato de Vinhos da Adega, O termostato de vinhos da adega controlava a temperatura da cava..

const PRECO_TERMOSTATO_VINHOS := 9579
const GORJETA_TERMOSTATO_VINHOS := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TERMOSTATO_VINHOS)
	comprada = true

static func gorjeta_termostato_vinhos() -> int:
	return GORJETA_TERMOSTATO_VINHOS if comprada else 0
