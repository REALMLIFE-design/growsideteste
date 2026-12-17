extends RefCounted
class_name RefilDoVentilador

## Fatia 226: o refil que destrava a terceira pás do ventilador de pé,
## comprado na Loja por R$250: ar girando mais forte, a flor rende
## mais — mais +1 brisa em cada colheita, por cima das pás antigas.

const PRECO_REFIL := 250
const BRISA_EXTRA := 1

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_REFIL):
		return false
	comprada = true
	return true

static func brisa_extra() -> int:
	if comprada:
		return BRISA_EXTRA
	return 0
