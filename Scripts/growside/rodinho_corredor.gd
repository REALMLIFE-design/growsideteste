extends RefCounted
class_name RodinhoDoCorredor

## Fatia 299: o rodinho de espuma que o Levi deixa no carrinho do
## zelador, comprado no celular por R$210: ronda de zelador aprovada
## paga +R$13 a mais no fim do turno.

const PRECO_RODINHO := 210
const EXTRA_POR_RONDA := 13

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_RODINHO):
		return false
	comprada = true
	return true

static func extra_ronda() -> int:
	if comprada:
		return EXTRA_POR_RONDA
	return 0
