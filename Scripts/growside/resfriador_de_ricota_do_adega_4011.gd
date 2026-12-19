class_name ResfriadorDeRicotaDoAdegaLote4011
extends RefCounted

## Fatia 4011: Resfriador de Ricota da Adega, O resfriador de ricota da adega mantinha os produtos frescos..

const PRECO_RICOTA_RESFRIADOR := 9674
const GORJETA_RICOTA_RESFRIADOR := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_RICOTA_RESFRIADOR)
	comprada = true

static func gorjeta_ricota_resfriador() -> int:
	return GORJETA_RICOTA_RESFRIADOR if comprada else 0
