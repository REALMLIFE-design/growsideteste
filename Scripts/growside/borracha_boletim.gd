extends RefCounted
class_name BorrachaDoBoletim

## Fatia 608: a borracha branca que apaga
## o erro sem rasgar a folha, comprada
## por R$682: cada visita rende +R$11
## da segunda chance que
## salva a prova.

const PRECO_BORRACHA := 682
const GORJETA_BORRACHA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_BORRACHA):
		return false
	comprada = true
	return true

static func gorjeta_borracha() -> int:
	if comprada:
		return GORJETA_BORRACHA
	return 0
