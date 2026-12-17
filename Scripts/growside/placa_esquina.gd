extends RefCounted
class_name PlacaDaEsquina

## Placa da esquina: R$250 na Loja do celular. O quadradinho de
## giz "tem aqui" no poste: fregues de passagem fecha mais fácil
## e a venda aprovada na esquina paga +R$11 de meia-boca.

const PRECO_PLACA := 250
const MEIA_BOCA_POR_VENDA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_PLACA):
		return false
	comprada = true
	return true

static func meia_boca() -> int:
	if comprada:
		return MEIA_BOCA_POR_VENDA
	return 0
