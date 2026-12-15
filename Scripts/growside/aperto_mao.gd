extends RefCounted
class_name ApertoDeMao

## Aperto de mão: R$270 na Loja do celular. O selo do Comendador:
## quando o Nino entra na aliança, cada contrato cumprido fecha
## com um aperto e uma gorjeta por cima do pagamento final.

const PRECO_APERTO := 270
const GORGETA_ALIANCA := 40

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_APERTO):
		return false
	comprada = true
	return true

static func gorjeta() -> int:
	if comprada and Comendador.alianca:
		return GORGETA_ALIANCA
	return 0
