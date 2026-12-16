extends RefCounted
class_name ReguaDaMargem

## Fatia 527: a regua de 30 centimetros que risca a margem da
## conta, comprada por R$439: cada boletim fechado com a margem
## na regua rende +R$11 da gorjeta da conta tracada linha reta.

const PRECO_REGUA := 439
const GORJETA_REGUA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_REGUA):
		return false
	comprada = true
	return true

static func gorjeta_regua() -> int:
	if comprada:
		return GORJETA_REGUA
	return 0
