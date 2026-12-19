class_name TarpDeLonaDaEsquina
extends RefCounted

## Fatia 3740: Tarp de Lona da Esquina, O tarp de lona da esquina protegia a banca da chuva forte..

const PRECO_PROTECAO := 9403
const GORJETA_PROTECAO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PROTECAO)
	comprada = true

static func gorjeta_protecao() -> int:
	return GORJETA_PROTECAO if comprada else 0
