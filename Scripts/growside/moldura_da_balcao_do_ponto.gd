class_name MolduraDoBalcaoDoPonto
extends RefCounted

## Fatia 1422: a moldura de foto na parede do ponto guardava a retrato da fundação da casa e a visita que olhava a moldura ouvia a história do primeiro café servido e cada visita rendia prata

const PRECO_MOLDURA := 3115
const GORJETA_MOLDURA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_MOLDURA)
	comprada = true

static func gorjeta_moldura() -> int:
	return GORJETA_MOLDURA if comprada else 0
