class_name LousaDeAnotacoesDaEsquina
extends RefCounted

## Fatia 3834: Lousa de Anotacoes da Esquina, A lousa de anotacoes da esquina exibia os recados da banca com giz..

const PRECO_ANOTACOES := 9497
const GORJETA_ANOTACOES := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_ANOTACOES)
	comprada = true

static func gorjeta_anotacoes() -> int:
	return GORJETA_ANOTACOES if comprada else 0
