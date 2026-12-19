class_name CoadorDeChiaDoBar
extends RefCounted

## Fatia 4067: Coador de Chia do Bar, O coador de chia do bar preparava a bebida da visita..

const PRECO_CHIA_COADOR := 9730
const GORJETA_CHIA_COADOR := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CHIA_COADOR)
	comprada = true

static func gorjeta_chia_coador() -> int:
	return GORJETA_CHIA_COADOR if comprada else 0
