extends RefCounted
class_name PulseiraDoSet

## Fatia 252: a pulseira do set, comprada na Loja por R$240.
## Pulseira neon de entrada: quem tá de pulseira é da casa —
## cada venda fechada dentro do baile paga +R$12 de cortesia
## do balcão.

const PRECO_PULSEIRA := 240
const CORTESIA_BALCAO := 12

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_PULSEIRA):
		return false
	comprada = true
	return true

static func cortesia() -> int:
	if comprada:
		return CORTESIA_BALCAO
	return 0
