extends RefCounted
class_name ChipDoCartao

## Fatia 301: o chip virgem que o Levi encaixa no cartão clonado,
## comprado no celular por R$230: bico de cartão aprovado deixa
## +R$18 de gorjeta na grana suja, da maquininha que passou limpa.

const PRECO_CHIP := 230
const GORJETA_POR_BICO := 18

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_CHIP):
		return false
	comprada = true
	return true

static func gorjeta_bico() -> int:
	if comprada:
		return GORJETA_POR_BICO
	return 0
