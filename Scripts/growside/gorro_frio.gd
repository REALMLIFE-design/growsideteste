extends RefCounted
class_name GorroDoFrio

## Fatia 204: o gorro de lã, comprado na Loja por R$210: o gorro
## de vó que vai por cima da capa na entrega fria — com a lanterna
## da bicicleta, o frete atrasado paga R$12 a mais ainda. Orelha
## quente, cliente satisfeito.

const PRECO_GORRO := 210
const GORJETA_EXTRA := 12

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_GORRO):
		return false
	comprada = true
	return true

static func gorjeta_extra() -> int:
	if comprada:
		return GORJETA_EXTRA
	return 0
