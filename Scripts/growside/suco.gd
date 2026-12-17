extends RefCounted
class_name SucoDaVo

## Fatia 154: o suco da vo, comprado na Loja por R$180: garrafa térmica
## com o suco de graviola que a dona Zé manda pro Nino tomar depois
## da pancada. Com o suco no bolso, o kit médico do mercado cura 80
## de vida em vez de 50 — remédio da vo vale mais que remédio de caixa.

const PRECO_SUCO := 180
const CURA_EXTRA := 30.0

static var na_bolsa := false

static func comprar() -> bool:
	if na_bolsa:
		return false
	if not Grana.gastar(PRECO_SUCO):
		return false
	na_bolsa = true
	return true

static func cura_extra() -> float:
	if na_bolsa:
		return CURA_EXTRA
	return 0.0
