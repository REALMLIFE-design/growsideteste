extends RefCounted
class_name CoximDoEvento

## Fatia 490: o coxim de espuma que amortece as cadeiras
## do evento da quadra, comprado por R$326: cada evento
## encerrado com a galera sentada macia rende +R$11 do
## agradecimento da bumbum confortável.

const PRECO_COXIM := 326
const GORJETA_COXIM := 11

static var comprado := false

static func comprar() -> bool:
	if comprado:
		return false
	if not Grana.gastar(PRECO_COXIM):
		return false
	comprado = true
	return true

static func gorjeta_coxim() -> int:
	if comprado:
		return GORJETA_COXIM
	return 0
