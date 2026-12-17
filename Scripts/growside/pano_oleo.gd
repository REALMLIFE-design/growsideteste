extends RefCounted
class_name PanoDoOleo

## Fatia 663: cada visita rende +R$11
## o pano que limpava a mao antes do lanche

const PRECO_PANO := 847
const GORJETA_PANO := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_PANO):
		return false
	comprada = true
	return true

static func gorjeta_pano() -> int:
	if comprada:
		return GORJETA_PANO
	return 0
