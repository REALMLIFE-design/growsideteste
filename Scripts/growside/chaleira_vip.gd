extends RefCounted
class_name ChaleiraDaDonaSol

## Fatia 248: a chaleira de cobre que fica na mesa da Dona Sol,
## comprada na Loja por R$240: cada entrega na casa dela vem com
## chá servido — e chá de cobre tem taxa: +R$18 por entrega.

const PRECO_CHALEIRA := 240
const CHA_SERVIDO := 18

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_CHALEIRA):
		return false
	comprada = true
	return true

static func cha_servido() -> int:
	if comprada:
		return CHA_SERVIDO
	return 0
