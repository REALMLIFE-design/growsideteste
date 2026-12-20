extends RefCounted
class_name TonelDaChuva

## Fatia 373: o tonel de chuva que encosta no canto do quintal,
## comprado no celular por R$250: água de graça da chuva e, a cada
## plantio, a brisa do tonel transborda pro dia do Levi.

const PRECO_TONEL := 250
const BRISA_PLANTIO := 2

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_TONEL):
		return false
	comprada = true
	return true

static func brisa_plantio() -> int:
	if comprada:
		return BRISA_PLANTIO
	return 0
