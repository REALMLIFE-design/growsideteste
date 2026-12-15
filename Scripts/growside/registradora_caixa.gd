extends RefCounted
class_name RegistradoraDoCaixa

## Fatia 359: a registradora que o Dede prendeu no balcão da feira,
## comprada no celular por R$240: o bip da venda virou musiquinha
## e cada semente comprada rende o troquinho do bip extra.

const PRECO_REGISTRADORA := 240
const BIP_EXTRA_POR_SEMENTE := 10

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_REGISTRADORA):
		return false
	comprada = true
	return true

static func bip_extra() -> int:
	if comprada:
		return BIP_EXTRA_POR_SEMENTE
	return 0
