extends RefCounted
class_name BilheteDoCaixa

## Fatia 202: o bilhete do caixa, comprado na Loja por R$230: o
## canhoto anotado no bolso que faz o caixinha da rifa render —
## quando o bilhete premiado sai, o prêmio paga R$15 a mais. Papel
## dobrado certo vale dinheiro dobrado.

const PRECO_BILHETE := 230
const PREMIO_EXTRA := 15

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_BILHETE):
		return false
	comprada = true
	return true

static func premio_extra() -> int:
	if comprada:
		return PREMIO_EXTRA
	return 0
