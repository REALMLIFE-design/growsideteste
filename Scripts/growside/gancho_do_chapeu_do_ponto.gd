class_name GanchoDoChapeuDoPonto
extends RefCounted

## Fatia 3463: Gancho do chapeu, o gancho do chapeu no ponto guardava o chapeu da visita e seca o pingar da chuva.

const PRECO_CHAPEU := 9126
const GORJETA_CHAPEU := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CHAPEU)
	comprada = true

static func gorjeta_chapeu() -> int:
	return GORJETA_CHAPEU if comprada else 0
