class_name GalinhaCaipiraDoQuintal
extends RefCounted

## Fatia 1326: a galinha caipira ciscando no quintal era o despertador da casa e a visita que acordava com o cacarejo já tomava café com ovo caipira fresquinho e cada visita rendia prata

const PRECO_GALINHA := 2827
const GORJETA_GALINHA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_GALINHA)
	comprada = true

static func gorjeta_galinha() -> int:
	return GORJETA_GALINHA if comprada else 0
