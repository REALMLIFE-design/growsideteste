extends RefCounted
class_name FichaDaCasa

## Fatia 183: a ficha da casa, comprada na Loja por R$290: a ficha
## de acrílico que o dono da mesinha "esquece" na mesa — junto com o
## dado do vinte, o dobra ou nada cai cara em 65% das apostas em vez
## de 55%. Ficha de casa boa é meio caminho pra sorte.

const PRECO_FICHA := 290
const CHANCE_EXTRA := 0.10

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_FICHA):
		return false
	comprada = true
	return true

static func chance_bonus() -> float:
	if comprada:
		return CHANCE_EXTRA
	return 0.0
