extends RefCounted
class_name ColarDeBotoes

## Fatia 164: o colar de botões, comprado na Loja por R$170: o colar
## artesanal que a dona da casa de farinha faz com botão sobrado —
## com a gravata do fechamento, o Levi fecha a venda com cara de
## gente grande de verdade: a gorjeta do som do carro cai em 70% das
## vendas da esquina em vez de 50%. Botão brilha, cliente solta grana.

const PRECO_COLAR := 170
const CHANCE_EXTRA := 0.20

static var comprado := false

static func comprar() -> bool:
	if comprado:
		return false
	if not Grana.gastar(PRECO_COLAR):
		return false
	comprado = true
	return true

static func chance_extra() -> float:
	if comprado:
		return CHANCE_EXTRA
	return 0.0
