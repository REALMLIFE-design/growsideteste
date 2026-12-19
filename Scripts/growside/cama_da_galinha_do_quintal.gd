class_name CamaDaGalinhaDoQuintal
extends RefCounted

## Fatia 2746: a cama da galinha do quintal era palha trocada todo sabado e a visita que ajeitava o ninho de palha nova colhia a clara do ovo caipira e cada visita rendia prata

const PRECO_CAMADAGALINHA := 7087
const GORJETA_CAMADAGALINHA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CAMADAGALINHA)
	comprada = true

static func gorjeta_camadagalinha() -> int:
	return GORJETA_CAMADAGALINHA if comprada else 0
