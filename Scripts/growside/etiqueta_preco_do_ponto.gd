class_name EtiquetaPrecoDoPonto
extends RefCounted

## Fatia 1852: a etiqueta de preço do ponto era escrita à mão no papel crepom e a visita que reclamava da etiqueta de preço do ponto fechava o negócio no dedo e cada visita rendia prata

const PRECO_etiquetapreco := 4405
const GORJETA_etiquetapreco := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_etiquetapreco)
	comprada = true

static func gorjeta_etiquetapreco() -> int:
	return GORJETA_etiquetapreco if comprada else 0
