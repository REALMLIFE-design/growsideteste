extends RefCounted
class_name ApitoDoMestre

## Fatia 476: o apito prateado do mestre de cerimônia,
## comprado por R$312: cada venda aprovada no baile
## com o apito no peito rende +R$11 do grito do mestre.

const PRECO_APITO_MESTRE := 312
const GORJETA_APITO := 11

static var comprado := false

static func comprar() -> bool:
	if comprado:
		return false
	if not Grana.gastar(PRECO_APITO_MESTRE):
		return false
	comprado = true
	return true

static func gorjeta_mestre() -> int:
	if comprado:
		return GORJETA_APITO
	return 0
