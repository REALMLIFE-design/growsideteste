class_name BuzinaDaEsquina
extends RefCounted

## Fatia 2359: buzina da esquina avisava a chegada e cada visita rendia prata

const PRECO_BUZINA := 5926
const GORJETA_BUZINA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BUZINA)
	comprada = true

static func gorjeta_buzina() -> int:
	return GORJETA_BUZINA if comprada else 0
