class_name CortinaDaVarandaDoAdego
extends RefCounted

## Fatia 3000: a cortina da varanda do adego de morim claro separava a conversa do vento da rua e a visita que conversou atrás da cortina da varanda contou segredo de família e cada visita rendia prata

const PRECO_CORTINAVARANDA := 7849
const GORJETA_CORTINAVARANDA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CORTINAVARANDA)
	comprada = true

static func gorjeta_cortinavaranda() -> int:
	return GORJETA_CORTINAVARANDA if comprada else 0
