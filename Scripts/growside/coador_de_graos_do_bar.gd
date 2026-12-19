class_name CoadorDeGraosDoBar
extends RefCounted

## Fatia 3997: Coador de Graos do Bar, O coador de graos do bar preparava a bebida da visita..

const PRECO_COADOR_GRAOS := 9660
const GORJETA_COADOR_GRAOS := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_COADOR_GRAOS)
	comprada = true

static func gorjeta_coador_graos() -> int:
	return GORJETA_COADOR_GRAOS if comprada else 0
