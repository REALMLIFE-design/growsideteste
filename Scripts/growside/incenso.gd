extends RefCounted
class_name IncensoDoSete

## Fatia 157: o incenso do sete, comprado na Loja por R$160: aquele
## pacotinho de incenso que a dona da loja de artigos jurou ser do
## bom. Aceso do lado da vela do altar, a cidade esquece mais ainda —
## o Calor esfria 40% mais rapido em vez de 25%. So funciona com a
## vela acesa: incenso sem vela e so cheirinho.

const PRECO_INCENSO := 160
const BONUS_INCENSO := 0.15

static var aceso := false

static func comprar() -> bool:
	if aceso:
		return false
	if not Grana.gastar(PRECO_INCENSO):
		return false
	aceso = true
	return true
