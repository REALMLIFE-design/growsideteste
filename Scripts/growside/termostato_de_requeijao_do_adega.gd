class_name TermostatoDeRequeijaoDoAdega
extends RefCounted

## Fatia 3996: Termostato de Requeijao da Adega, O termostato de requeijao da adega controlava a temperatura dos produtos..

const PRECO_TERMOSTATO_REQUEIJAO := 9659
const GORJETA_TERMOSTATO_REQUEIJAO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TERMOSTATO_REQUEIJAO)
	comprada = true

static func gorjeta_termostato_requeijao() -> int:
	return GORJETA_TERMOSTATO_REQUEIJAO if comprada else 0
