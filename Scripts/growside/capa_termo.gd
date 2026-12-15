extends RefCounted
class_name CapaDoTermometro

## Fatia 184: a capa do termômetro, comprada na Loja por R$230: a
## capa de borracha que protege o vidro do suor da mao — com o
## termômetro no pescoço, o Nino lê o Calor sem tremer: o Calor
## desce 45% mais rápido depois da metade do limite em vez de 20%.

const PRECO_CAPA := 230
const ACELERACAO_EXTRA := 0.25

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_CAPA):
		return false
	comprada = true
	return true

static func aceleracao_extra() -> float:
	if comprada:
		return ACELERACAO_EXTRA
	return 0.0
