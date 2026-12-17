extends RefCounted
class_name RefriGeladoDaVo

## Fatia 162: o refri gelado da vó, comprado na Loja por R$140: a
## garrafinha que a vó manda escondida na marmita — comida boa com
## bebida gelada vira festa: com a marmita na mesa, o corpo regenera
## +8 de vida por segundo em vez de +5. Refri de vó não tem valor.

const PRECO_REFRI := 140
const REGEN_BONUS := 3.0

static var comprado := false

static func comprar() -> bool:
	if comprado:
		return false
	if not Grana.gastar(PRECO_REFRI):
		return false
	comprado = true
	return true

static func regen_bonus() -> float:
	if comprado:
		return REGEN_BONUS
	return 0.0
