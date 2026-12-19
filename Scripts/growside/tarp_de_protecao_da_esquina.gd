class_name TarpDeProtecaoDaEsquina
extends RefCounted

## Fatia 3750: Tarp de Protecao da Esquina, O tarp de protecao da esquina cobria a banca nas horas de chuva..

const PRECO_PROTECAO := 9413
const GORJETA_PROTECAO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PROTECAO)
	comprada = true

static func gorjeta_protecao() -> int:
	return GORJETA_PROTECAO if comprada else 0
