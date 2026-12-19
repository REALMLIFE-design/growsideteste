class_name ResfriadorDeManteigaDoAdega
extends RefCounted

## Fatia 3951: Resfriador de Manteiga da Adega, O resfriador de manteiga da adega mantinha os produtos frescos..

const PRECO_MANTEIGA := 9614
const GORJETA_MANTEIGA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_MANTEIGA)
	comprada = true

static func gorjeta_manteiga() -> int:
	return GORJETA_MANTEIGA if comprada else 0
