extends RefCounted
class_name MegafoneDaPraca

## Fatia 165: o megafone da praça, comprado na Loja por R$220: o
## megafone emprestado do fiscal de feira aposentado — com o grito
## de pregão na voz, o aparelho encara a fila inteira: quando a
## cidade enche, a venda na rua paga 100% a mais em vez de 80%.

const PRECO_MEGAFONE := 220
const BONUS_EXTRA := 0.20

static var comprado := false

static func comprar() -> bool:
	if comprado:
		return false
	if not Grana.gastar(PRECO_MEGAFONE):
		return false
	comprado = true
	return true

static func bonus_extra() -> float:
	if comprado:
		return BONUS_EXTRA
	return 0.0
