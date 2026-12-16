extends RefCounted
class_name GuardanapoDaSede

## Fatia 503: o guardanapo de papel fino que a vó dobra
## em triângulo na mesa da sede, comprado por R$367: cada
## renda da sede com o copo servido no guardanapo rende
## +R$10 do mimo da mesa posta com capricho.

const PRECO_GUARDANAPO := 367
const GORJETA_GUARDANAPO := 10

static var comprado := false

static func comprar() -> bool:
	if comprado:
		return false
	if not Grana.gastar(PRECO_GUARDANAPO):
		return false
	comprado = true
	return true

static func gorjeta_guardanapo() -> int:
	if comprado:
		return GORJETA_GUARDANAPO
	return 0
