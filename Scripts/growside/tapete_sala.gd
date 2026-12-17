extends RefCounted
class_name TapeteDaSala

## Fatia 415: o tapete de tear que a vó tece pra sala da Dona Sol,
## comprado no celular por R$250: sala arrumada rende a caixinha do
## tear a cada entrega no VIP.

const PRECO_TAPETE := 250
const CAIXINHA_TEAR := 10

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_TAPETE):
		return false
	comprada = true
	return true

static func caixinha_tear() -> int:
	if comprada:
		return CAIXINHA_TEAR
	return 0
