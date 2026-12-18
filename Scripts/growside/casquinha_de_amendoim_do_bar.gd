class_name CasquinhaDeAmendoimDoBar
extends RefCounted

## Fatia 2768: a casquinha de amendoim do bar era o cone de papel do amendoim torrado e a visita que descascava o amendoim na mesa deixava a casquinha cheia de causos e cada visita rendia prata

const PRECO_CASQUINHA := 7153
const GORJETA_CASQUINHA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CASQUINHA)
	comprada = true

static func gorjeta_casquinha() -> int:
	return GORJETA_CASQUINHA if comprada else 0
