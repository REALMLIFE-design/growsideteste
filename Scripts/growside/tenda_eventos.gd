extends RefCounted
class_name TendaDoEventos

## Fatia 706: cada visita rende +R$11
## a tenda que abrigava a festa quando o céu virava

const PRECO_TENDA := 976
const GORJETA_TENDA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_TENDA):
		return false
	comprada = true
	return true

static func gorjeta_tenda() -> int:
	if comprada:
		return GORJETA_TENDA
	return 0
