extends RefCounted
class_name CanetaDoFiado

## Fatia 408: a caneta bic quatro cores que risca a dívida do caderno
## com estilo, comprada no celular por R$240: quitação riscada bonita
## rende a gorjeta da caneta a cada pagamento do fiado.

const PRECO_CANETA := 240
const GORJETA_RISCAR := 9

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_CANETA):
		return false
	comprada = true
	return true

static func gorjeta_riscar() -> int:
	if comprada:
		return GORJETA_RISCAR
	return 0
