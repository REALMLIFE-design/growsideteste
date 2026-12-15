class_name GuardaChuvaDaQuebrada
extends RefCounted

## Guarda-Chuva da Quebrada: R$260 na Loja do celular. O guarda-chuva
## xadrez da dona: quando chove na quebrada, cada venda do ponto
## paga +R$15, porque fregues debaixo de chuva fecha na hora.

const PRECO_GUARDA_CHUVA := 260
const BONUS_POR_VENDA_NA_CHUVA := 15

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_GUARDA_CHUVA):
		return false
	comprada = true
	return true

static func bonus_chuva() -> int:
	if comprada and Eventos.ativo("chuva"):
		return BONUS_POR_VENDA_NA_CHUVA
	return 0
