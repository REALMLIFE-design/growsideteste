extends RefCounted
class_name GuaritaDaBoqueira

## Fatia 300: a guarita de guardar a boqueira do laranja, comprada no
## celular por R$250: bico de laranja aprovado deixa +R$16 de gorjeta
## na grana suja, direto do revendedor da esquina.

const PRECO_GUARITA := 250
const GORJETA_POR_BICO := 16

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_GUARITA):
		return false
	comprada = true
	return true

static func gorjeta_bico() -> int:
	if comprada:
		return GORJETA_POR_BICO
	return 0
