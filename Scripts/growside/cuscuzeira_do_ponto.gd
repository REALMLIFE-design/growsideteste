class_name CuscuzeiraDoPonto
extends RefCounted

## Fatia 1347: a cuscuzeira de alumínio no fogão do ponto soltava o vapor do cuscuz da manhã e a visita que chegava com o vapor no rosto já sentava na mesa e cada visita rendia prata

const PRECO_CUSCUZEIRA := 2890
const GORJETA_CUSCUZEIRA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CUSCUZEIRA)
	comprada = true

static func gorjeta_cuscuzeira() -> int:
	return GORJETA_CUSCUZEIRA if comprada else 0
