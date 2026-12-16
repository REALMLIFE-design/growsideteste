extends RefCounted
class_name PanoDaAdega

## Fatia 687: cada visita rende +R$11
## o pano que limpava a mesa antes do proximo

const PRECO_PANO_ADEGA := 919
const GORJETA_PANO_ADEGA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_PANO_ADEGA):
		return false
	comprada = true
	return true

static func gorjeta_pano_adega() -> int:
	if comprada:
		return GORJETA_PANO_ADEGA
	return 0
