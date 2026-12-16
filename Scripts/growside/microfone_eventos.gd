extends RefCounted
class_name MicrofoneDoEventos

## Fatia 745: cada visita rende +R$11
## o microfone que anunciava o sorteio e a rua parava pra ouvir

const PRECO_MICROFONE := 1093
const GORJETA_MICROFONE := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_MICROFONE):
		return false
	comprada = true
	return true

static func gorjeta_microfone() -> int:
	if comprada:
		return GORJETA_MICROFONE
	return 0
