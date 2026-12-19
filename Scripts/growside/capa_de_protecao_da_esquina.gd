class_name CapaDeProtecaoDaEsquina
extends RefCounted

## Fatia 3810: Capa de Protecao da Esquina, A capa de protecao da esquina cobria a banca quando chovia..

const PRECO_PROTECAO := 9473
const GORJETA_PROTECAO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PROTECAO)
	comprada = true

static func gorjeta_protecao() -> int:
	return GORJETA_PROTECAO if comprada else 0
