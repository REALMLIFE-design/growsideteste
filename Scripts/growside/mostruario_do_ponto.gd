class_name MostruarioDoPonto
extends RefCounted

## Fatia 1797: o mostruário do ponto renovava a vitrine na primeira segunda do mês e a visita que olhava o mostruário do ponto voltava pro lançamento e cada visita rendia prata

const PRECO_mostruario := 4240
const GORJETA_mostruario := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_mostruario)
	comprada = true

static func gorjeta_mostruario() -> int:
	return GORJETA_mostruario if comprada else 0
