class_name CaixoteDaMacaDaEsquina
extends RefCounted

## Fatia 3049: o caixote da maca da esquina de fundo furado respirava a fruta sem murchar e a visita que virou o caixote da maca achou a duzia escondida do fundo e cada visita rendia prata

const PRECO_CAIXOTEMACA := 7996
const GORJETA_CAIXOTEMACA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CAIXOTEMACA)
	comprada = true

static func gorjeta_caixotemaca() -> int:
	return GORJETA_CAIXOTEMACA if comprada else 0
