extends RefCounted
class_name BorraoDoBoletim

## Fatia 764: cada visita rende +R$11
## o borrão de tinta que riscava o fiado pago e virava marca de confiança

const PRECO_BORRAO := 1150
const GORJETA_BORRAO := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_BORRAO):
		return false
	comprada = true
	return true

static func gorjeta_borrao() -> int:
	if comprada:
		return GORJETA_BORRAO
	return 0
