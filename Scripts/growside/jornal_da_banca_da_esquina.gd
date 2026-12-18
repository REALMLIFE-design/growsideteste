class_name JornalDaBancaDaEsquina
extends RefCounted

## Fatia 2964: o jornal da banca da esquina dobrado na meio dia era lido por toda a fila em voz alta e a visita que leu o jornal da banca comentou o jogo com a feira inteira e cada visita rendia prata

const PRECO_JORNALBANCA := 7741
const GORJETA_JORNALBANCA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_JORNALBANCA)
	comprada = true

static func gorjeta_jornalbanca() -> int:
	return GORJETA_JORNALBANCA if comprada else 0
