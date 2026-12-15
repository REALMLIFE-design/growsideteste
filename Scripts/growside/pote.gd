extends RefCounted
class_name PoteDoCofre

## Pote do cofre: R$350 na Loja do celular. O pote de maionese vazio
## que o Nino encosta do lado do cofre — teto sobe +R$1500: grana
## guardada que a policia nao encosta, só que cabe mais.

const PRECO_POTE := 350
const TETO_EXTRA := 1500

static var comprado := false

static func comprar() -> bool:
	if comprado:
		return false
	if not Grana.gastar(PRECO_POTE):
		return false
	comprado = true
	return true

static func extra() -> int:
	if comprado:
		return TETO_EXTRA
	return 0
