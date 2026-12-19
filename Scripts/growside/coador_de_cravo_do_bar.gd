class_name CoadorDeCravoDoBar
extends RefCounted

## Fatia 3947: Coador de Cravo do Bar, O coador de cravo do bar preparava a bebida da visita..

const PRECO_COADOR_CRAVO := 9610
const GORJETA_COADOR_CRAVO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_COADOR_CRAVO)
	comprada = true

static func gorjeta_coador_cravo() -> int:
	return GORJETA_COADOR_CRAVO if comprada else 0
