class_name BalcaoDeFumewayDoPonto
extends RefCounted

## Fatia 1237: o balcao de madeira clara do ponto ficava de frente pro campo e a visita encostava ali pra bater papo vendo o trigo la fora e cada visita rendia prata

const PRECO_BALCAO := 2572
const GORJETA_BALCAO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BALCAO)
	comprada = true

static func gorjeta_balcao() -> int:
	return GORJETA_BALCAO if comprada else 0
