class_name LonaDeProtecaoDaEsquina
extends RefCounted

## Fatia 3720: Lona de Protecao da Esquina, A lona de protecao da esquina cobria a banca quando chovia..

const PRECO_PROTECAO := 9383
const GORJETA_PROTECAO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PROTECAO)
	comprada = true

static func gorjeta_protecao() -> int:
	return GORJETA_PROTECAO if comprada else 0
