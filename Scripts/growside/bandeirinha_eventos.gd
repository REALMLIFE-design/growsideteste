extends RefCounted
class_name BandeirinhaDoEventos

## Fatia 680: cada visita rende +R$11
## a bandeirinha que anunciava a festa de longe

const PRECO_BANDEIRINHA := 898
const GORJETA_BANDEIRINHA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_BANDEIRINHA):
		return false
	comprada = true
	return true

static func gorjeta_bandeirinha() -> int:
	if comprada:
		return GORJETA_BANDEIRINHA
	return 0
