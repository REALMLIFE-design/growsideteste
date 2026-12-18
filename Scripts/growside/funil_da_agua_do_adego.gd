class_name FunilDaAguaDoAdego
extends RefCounted

## Fatia 3005: o funil da agua do adego de lata antiga enchia o bule sem derramar no balcão e a visita que segurou o funil da agua ajudou a dona na correria da manha e cada visita rendia prata

const PRECO_FUNILAGUA := 7864
const GORJETA_FUNILAGUA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_FUNILAGUA)
	comprada = true

static func gorjeta_funilagua() -> int:
	return GORJETA_FUNILAGUA if comprada else 0
