extends RefCounted
class_name CartaoDoTaxi

## Cartão de fidelidade do taxi: R$240 na Loja do celular. O cartão
## furadinho que o taxista carimba a cada corrida — na décima fura
## sozinho: corrida sai R$12 em vez de R$20, a vida toda.

const PRECO_CARTAO := 240
const PRECO_CORRIDA_PROMO := 12

static var comprado := false

static func comprar() -> bool:
	if comprado:
		return false
	if not Grana.gastar(PRECO_CARTAO):
		return false
	comprado = true
	return true

static func preco_corrida() -> int:
	if comprado:
		# Fatia 170 (Costura do Taxista): banco novo, corrida mais barata.
		return PRECO_CORRIDA_PROMO - CosturaDoTaxista.desconto_extra()
	return PontoDeTaxi.PRECO_CORRIDA
