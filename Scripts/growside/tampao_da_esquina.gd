class_name TampaoDaEsquina
extends RefCounted

## Fatia 2654: o tampao de ferro da esquina que cantava quando o caminhao passava, virou sino da vila

const PRECO_TAMPAO := 6811
const GORJETA_TAMPAO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TAMPAO)
	comprada = true

static func gorjeta_tampao() -> int:
	return GORJETA_TAMPAO if comprada else 0
