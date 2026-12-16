extends RefCounted
class_name TrevoDaSorte

## Fatia 558: o trevo de quatro folhas que fica
## colado no espelho do bolao, comprado por R$532:
## cada sorteio rende +R$11 do azar que o trevo
## afasta na hora do numero sair.

const PRECO_TREVO := 532
const GORJETA_TREVO := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_TREVO):
		return false
	comprada = true
	return true

static func gorjeta_trevo() -> int:
	if comprada:
		return GORJETA_TREVO
	return 0
