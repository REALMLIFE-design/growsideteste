extends RefCounted
class_name BalancaDePrecisao

## Balanca de precisao: R$550 na Loja do celular. A balanca digital
## de cozinha, calibrada com peso padrao. Nada de dedo no pacote:
## a brisa sai sempre na medida e o fregues confia — cada venda
## fechada na esquina paga 8% a mais de preco.

const PRECO_BALANCA := 550
const FATOR_PRECO := 1.08

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_BALANCA):
		return false
	comprada = true
	return true

static func fator() -> float:
	if comprada:
		return FATOR_PRECO
	return 1.0
