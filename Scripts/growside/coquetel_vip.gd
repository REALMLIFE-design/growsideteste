extends RefCounted
class_name CoquetelDoVip

## Fatia 770: cada visita rende +R$11
## o coquetel com dois guardanapos que so o camarote servia

const PRECO_COQUETEL := 1168
const GORJETA_COQUETEL := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_COQUETEL):
		return false
	comprada = true
	return true

static func gorjeta_coquetel() -> int:
	if comprada:
		return GORJETA_COQUETEL
	return 0
