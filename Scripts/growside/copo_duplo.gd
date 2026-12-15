extends RefCounted
class_name CopoDoDoseDupla

## Fatia 188: o copo do dose dupla, comprado na Loja por R$240: o
## copo rachado que o fregues antigo deixou no balcao — junto com o
## sino, a venda dupla cai em 25% das vendas em vez de 15%. Quem
## bebe no copo de sempre volta, e sempre traz mais um.

const PRECO_COPO := 240
const CHANCE_EXTRA := 0.10

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_COPO):
		return false
	comprada = true
	return true

static func chance_extra() -> float:
	if comprada:
		return CHANCE_EXTRA
	return 0.0
