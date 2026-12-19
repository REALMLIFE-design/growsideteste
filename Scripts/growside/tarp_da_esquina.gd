class_name TarpDaEsquina
extends RefCounted

## Fatia 3730: Tarp da Esquina, O tarp da esquina cobria a banca quando a chuva apertava..

const PRECO_PROTECAO := 9393
const GORJETA_PROTECAO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PROTECAO)
	comprada = true

static func gorjeta_protecao() -> int:
	return GORJETA_PROTECAO if comprada else 0
