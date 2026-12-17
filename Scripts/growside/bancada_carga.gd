extends RefCounted
class_name BancadaDeCarga

## Fatia 222: a bancada de carga que o Nino prende na caçamba do
## carro, comprada na Loja por R$250: pacote amarrado direito não
## mexe na curva — cada entrega da Smokeway paga +R$15 sujo de
## gorjeta da central.

const PRECO_BANCADA := 250
const ENTREGA_EXTRA := 15

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_BANCADA):
		return false
	comprada = true
	return true

static func entrega_extra() -> int:
	if comprada:
		return ENTREGA_EXTRA
	return 0
