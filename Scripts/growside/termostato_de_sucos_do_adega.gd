class_name TermostatoDeSucosDoAdega
extends RefCounted

## Fatia 3946: Termostato de Sucos da Adega, O termostato de sucos da adega controlava a temperatura das bebidas..

const PRECO_TERMOSTATO_SUCOS := 9609
const GORJETA_TERMOSTATO_SUCOS := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TERMOSTATO_SUCOS)
	comprada = true

static func gorjeta_termostato_sucos() -> int:
	return GORJETA_TERMOSTATO_SUCOS if comprada else 0
