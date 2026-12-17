class_name IsqueiroDoBaile
extends RefCounted

## Isqueiro do Baile: R$250 na Loja do celular. O isqueiro de chama
## colorida no bolso: quando a venda no baile reprova, a resenha
## ainda paga +R$12 de caixinha pra não perder a noite.

const PRECO_ISQUEIRO := 250
const CAIXINHA_REPROVADA := 12

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_ISQUEIRO):
		return false
	comprada = true
	return true

static func caixinha() -> int:
	if comprada:
		return CAIXINHA_REPROVADA
	return 0
