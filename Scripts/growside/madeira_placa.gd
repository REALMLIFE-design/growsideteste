extends RefCounted
class_name MadeiraDaPlaca

## Fatia 623: a madeira nobre
## que segura o nome na chuva, comprada
## por R$727: cada visita rende +R$11
## da placa que nao
## apodrece.

const PRECO_MADEIRA := 727
const GORJETA_MADEIRA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_MADEIRA):
		return false
	comprada = true
	return true

static func gorjeta_madeira() -> int:
	if comprada:
		return GORJETA_MADEIRA
	return 0
