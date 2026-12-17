extends RefCounted
class_name CaderninhoDeVeludo

## Fatia 319: o caderninho de veludo que o Nino troca pelo de papel
## do fiado, comprado no celular por R$210: cada pagamento do fiado
## rende a caixinha da padaria pelo caderno de luxo.

const PRECO_CADERNINHO := 210
const CAIXINHA_POR_PAGAMENTO := 10

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_CADERNINHO):
		return false
	comprada = true
	return true

static func caixinha_padaria() -> int:
	if comprada:
		return CAIXINHA_POR_PAGAMENTO
	return 0
