class_name SaboneteDeChoaoDaEsquina
extends RefCounted

## Fatia 3572: Sabonete de Choao da Esquina, O sabonete de choao na esquina lavava as mao da visita e cheirava a banca limpa..

const PRECO_SABONETE := 9235
const GORJETA_SABONETE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_SABONETE)
	comprada = true

static func gorjeta_sabonete() -> int:
	return GORJETA_SABONETE if comprada else 0
