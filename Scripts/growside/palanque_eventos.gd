extends RefCounted
class_name PalanqueDoEventos

## Fatia 771: cada visita rende +R$11
## o palanque de madeira onde a festa inteira cabia pra ver o premio

const PRECO_PALANQUE := 1171
const GORJETA_PALANQUE := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_PALANQUE):
		return false
	comprada = true
	return true

static func gorjeta_palanque() -> int:
	if comprada:
		return GORJETA_PALANQUE
	return 0
