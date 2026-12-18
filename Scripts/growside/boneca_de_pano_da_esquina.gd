class_name BonecaDePanoDaEsquina
extends RefCounted

## Fatia 1989: a boneca de pano da esquina ficava na vitrine da costureira com o vestido de retalho e a menina que ganhou a boneca de pano da esquina carregou o brinquedo até a escola e cada visita rendia prata

const PRECO_BONECAPANO := 4816
const GORJETA_BONECAPANO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BONECAPANO)
	comprada = true

static func gorjeta_bonecapano() -> int:
	return GORJETA_BONECAPANO if comprada else 0
