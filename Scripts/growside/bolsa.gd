extends RefCounted
class_name BolsaCosturada

## Bolsa costurada na forração: R$210 na Loja do celular. A vó do
## Nino costura um fundo falso grosso na mochila — junto com o
## cadeado, ate 6 brisa sobrevivem na conducao, em vez das 3 de antes.

const PRECO_BOLSA := 210
const PROTECAO_EXTRA := 6
const PROTECAO_PADRAO := 3

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_BOLSA):
		return false
	comprada = true
	return true

static func protecao() -> int:
	if comprada:
		return PROTECAO_EXTRA
	return PROTECAO_PADRAO
