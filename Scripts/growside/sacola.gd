extends RefCounted
class_name SacolaDoCorredor

## Sacola do corredor: R$700 na Loja do celular. Uma sacola de
## mercado pendurada na mao, pra levar mais um pacote na mesma
## saida. Junto com a mochila termica, cada venda sai com 3
## unidades de brisa — o fregues leva tudo e a fila anda.

const PRECO_SACOLA := 700
const EXTRA_POR_VENDA := 1

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_SACOLA):
		return false
	comprada = true
	return true

static func extra() -> int:
	if comprada:
		return EXTRA_POR_VENDA
	return 0
