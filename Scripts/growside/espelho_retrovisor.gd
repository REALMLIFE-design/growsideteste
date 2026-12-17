extends RefCounted
class_name EspelhoRetrovisor

## Fatia 431: o espelhinho retrovisor que o mecânico da esquina
## roubou do sucata e trocou por um lanche, comprado no celular por
## R$235: cada frete no prazo rende +R$10 sujo do retorno limpo.

const PRECO_ESPELHO := 235
const GORJETA_ESPELHO := 10

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_ESPELHO):
		return false
	comprada = true
	return true

static func gorjeta_retorno() -> int:
	if comprada:
		return GORJETA_ESPELHO
	return 0
