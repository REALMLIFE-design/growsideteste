class_name TermostatoDeCervejasDoAdega
extends RefCounted

## Fatia 3926: Termostato de Cervejas da Adega, O termostato de cervejas da adega controlava a temperatura das garrafas..

const PRECO_TERMOSTATO_CERVEJAS := 9589
const GORJETA_TERMOSTATO_CERVEJAS := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TERMOSTATO_CERVEJAS)
	comprada = true

static func gorjeta_termostato_cervejas() -> int:
	return GORJETA_TERMOSTATO_CERVEJAS if comprada else 0
