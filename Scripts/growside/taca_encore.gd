extends RefCounted
class_name TacaDoEncore

## Taça do encore: R$260 na Loja do celular. A taça giratória no
## balcão do baile: quando a venda fecha no beat, a galera pede
## encore e o Nino ainda embolsa +R$15 por venda aprovada.

const PRECO_TACA := 260
const ENCORE_POR_VENDA := 15

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_TACA):
		return false
	comprada = true
	return true

static func encore() -> int:
	if comprada:
		return ENCORE_POR_VENDA
	return 0
