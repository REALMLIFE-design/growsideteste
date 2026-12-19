class_name CaxixiDoPonto
extends RefCounted

## Fatia 1362: o caxixi pendurado no prego do ponto marcava o ritmo da cozinha e a visita que pedia uma música saia cantando com a panela no ritmo e cada visita rendia prata

const PRECO_CAXIXI := 2935
const GORJETA_CAXIXI := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CAXIXI)
	comprada = true

static func gorjeta_caxixi() -> int:
	return GORJETA_CAXIXI if comprada else 0
