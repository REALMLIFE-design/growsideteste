extends RefCounted
class_name ToalhaDaMao

## Fatia 205: a toalha da mão, comprada na Loja por R$240: a
## toalhinha no pulso que o Levi usa pra limpar a mao entre uma
## venda e outra — cliente aperta a mao limpa e confia mais: a
## venda na esquina paga +5% de preço por cima de tudo.

const PRECO_TOALHA := 240
const FATOR_EXTRA := 1.05

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_TOALHA):
		return false
	comprada = true
	return true

static func fator_extra() -> float:
	if comprada:
		return FATOR_EXTRA
	return 1.0
