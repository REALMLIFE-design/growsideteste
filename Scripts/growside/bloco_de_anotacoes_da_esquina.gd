class_name BlocoDeAnotacoesDaEsquina
extends RefCounted

## Fatia 3734: Bloco de Anotacoes da Esquina, O bloco de anotacoes da esquina registrava os recados da banca..

const PRECO_ANOTACOES := 9397
const GORJETA_ANOTACOES := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_ANOTACOES)
	comprada = true

static func gorjeta_anotacoes() -> int:
	return GORJETA_ANOTACOES if comprada else 0
