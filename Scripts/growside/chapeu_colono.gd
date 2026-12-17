class_name ChapeuDoColono
extends RefCounted

## Chapéu do Colono: R$240 na Loja do celular. O chapéu de palha
## na feira: cada semente comprada no mercado vem com +1 de
## desconto simbólico devolvido em troquinho.

const PRECO_CHAPEU := 240
const TROQUINHO_POR_SEMENTE := 1

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_CHAPEU):
		return false
	comprada = true
	return true

static func troquinho() -> int:
	if comprada:
		return TROQUINHO_POR_SEMENTE
	return 0
