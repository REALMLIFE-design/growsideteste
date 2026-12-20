extends RefCounted
class_name BinoculoDoVigia

## Fatia 161: o binóculo do vigia, comprado na Loja por R$240: o
## binóculo de teatro que o velho da laje aposenta e deixa pro Levi —
## com o apito na varanda, o vigia enxerga o guarda de longe: ele
## corta 80% do Calor em vez de 65%. Olho vivo vale por dois.

const PRECO_BINOCULO := 240
const BONUS_CORTE := 0.15

static var comprado := false

static func comprar() -> bool:
	if comprado:
		return false
	if not Grana.gastar(PRECO_BINOCULO):
		return false
	comprado = true
	return true

static func bonus_corte() -> float:
	if comprado:
		return BONUS_CORTE
	return 0.0
