extends RefCounted
class_name FundoDoCofre

## Fundo do cofre: R$210 na Loja do celular. O fundo de garantia
## da esquina: cada saque do cofre devolve 2% de volta pra carteira
## — quem guarda na quebrada nunca sai no prejuízo.

const PRECO_FUNDO := 210
const TAXA_DEVOLUCAO := 0.02

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_FUNDO):
		return false
	comprada = true
	return true

static func devolucao(saque: int) -> int:
	if comprada and saque > 0:
		return int(saque * TAXA_DEVOLUCAO)
	return 0
