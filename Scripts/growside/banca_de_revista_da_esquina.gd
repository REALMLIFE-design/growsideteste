class_name BancaDeRevistaDaEsquina
extends RefCounted

## Fatia 3615: Banca de Revista da Esquina, A banca de revista da esquina trazia as novidades da semana para a visita ler..

const PRECO_REVISTA := 9278
const GORJETA_REVISTA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_REVISTA)
	comprada = true

static func gorjeta_revista() -> int:
	return GORJETA_REVISTA if comprada else 0
