extends RefCounted
class_name SinetaDoFiado

## Fatia 547: a sineta na porta da mercearia do fiado,
## comprada por R$499: cada cobranca rende +R$11
## da gorjeta do fregues que avisa que chegou
## pra pagar.

const PRECO_SINETA := 499
const GORJETA_SINETA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_SINETA):
		return false
	comprada = true
	return true

static func gorjeta_sineta() -> int:
	if comprada:
		return GORJETA_SINETA
	return 0
