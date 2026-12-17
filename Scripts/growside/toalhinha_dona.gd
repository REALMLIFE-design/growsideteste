extends RefCounted
class_name ToalhinhaDaDona

## Fatia 443: a toalhinha bordada que forra a bandeja da entrega,
## comprada no celular por R$228: quitute chegando caprichado na
## casa da Dona Sol rende +R$11 de caixinha da toalha bordada.

const PRECO_TOALHINHA := 228
const CAIXINHA_TOALHINHA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_TOALHINHA):
		return false
	comprada = true
	return true

static func caixinha_toalhinha() -> int:
	if comprada:
		return CAIXINHA_TOALHINHA
	return 0
