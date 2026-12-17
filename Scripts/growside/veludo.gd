extends RefCounted
class_name CarteiraDeVeludo

## Carteira de veludo: R$420 na Loja do celular. O couro gasto que o
## velho do camelô vendeu pro Nino — dizem que carteira de veludo
## segura grana na mão: quando a venda treme, o cliente leva na
## dúvida mas paga quase o preço cheio (90% em vez da metade).

const PRECO_CARTEIRA := 420
const PAGAMENTO_TREMIDO := 0.9

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_CARTEIRA):
		return false
	comprada = true
	return true

static func fator_tremida() -> float:
	if comprada:
		return PAGAMENTO_TREMIDO
	return 0.5
