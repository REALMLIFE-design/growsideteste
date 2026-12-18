class_name CovaDoLicuriDoQuintal
extends RefCounted

## Fatia 3331: Cova do licuri no quintal, coquinho do sertao que o Nino plantou lembrando da terra da mae.

const PRECO_COVALICURI := 8842
const GORJETA_COVALICURI := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_COVALICURI)
	comprada = true

static func gorjeta_covalicuri() -> int:
	return GORJETA_COVALICURI if comprada else 0
