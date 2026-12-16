extends RefCounted
class_name GibiDoFiado

## Fatia 419: o gibizinho da esquina que o Nino deixa do lado do
## caderninho de fiado, comprado no celular por R$245: cada cobrança
## em atraso o convence a baixar mais R$18 da dívida na hora.

const PRECO_GIBI := 245
const ABAIXAR_POR_COBRANCA := 18

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_GIBI):
		return false
	comprada = true
	return true

static func abaixar() -> int:
	if comprada:
		return ABAIXAR_POR_COBRANCA
	return 0
