extends RefCounted
class_name TochaDoEventos

## Fatia 784: cada visita rende +R$11
## a tocha que iluminava a entrada e anunciava que a festa começou

const PRECO_TOCHA := 1210
const GORJETA_TOCHA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_TOCHA):
		return false
	comprada = true
	return true

static func gorjeta_tocha() -> int:
	if comprada:
		return GORJETA_TOCHA
	return 0
