class_name CaixaDeLataDaEsquina
extends RefCounted

## Fatia 2589: lata de leite condensado guardando parafuso na esquina

const PRECO_CAIXALATA := 6616
const GORJETA_CAIXALATA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CAIXALATA)
	comprada = true

static func gorjeta_caixalata() -> int:
	return GORJETA_CAIXALATA if comprada else 0
