extends RefCounted
class_name LencoDoPescoco

## Fatia 160: o lenço do pescoço, comprado na Loja por R$210: o lenço
## rasgado que o pescador da beira do rio doa pro Nino — com o capuz
## do silêncio, abaixou a cabeça virou pedra no meio da multidão: a
## venda na esquina gera 20% menos Calor em vez de 10%.

const PRECO_LENCO := 210
const BONUS_LENCO := 0.10

static var comprado := false

static func comprar() -> bool:
	if comprado:
		return false
	if not Grana.gastar(PRECO_LENCO):
		return false
	comprado = true
	return true

static func reducao_extra() -> float:
	if comprado:
		return BONUS_LENCO
	return 0.0
