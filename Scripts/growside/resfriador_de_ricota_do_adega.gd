class_name ResfriadorDeRicotaDoAdega
extends RefCounted

## Fatia 4001: Resfriador de Ricota da Adega, O resfriador de ricota da adega mantinha os produtos frescos..

const PRECO_RICOTA := 9664
const GORJETA_RICOTA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_RICOTA)
	comprada = true

static func gorjeta_ricota() -> int:
	return GORJETA_RICOTA if comprada else 0
