extends RefCounted
class_name BaldeDaLavagem

## Balde da lavagem: R$210 na Loja do celular. O balde com sabão
## de coco na lavanderia: cada lavagem de grana suja devolve
## +R$10 limpinho de bônus pro esforço.

const PRECO_BALDE := 210
const BONUS_POR_LAVAGEM := 10

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_BALDE):
		return false
	comprada = true
	return true

static func bonus() -> int:
	if comprada:
		return BONUS_POR_LAVAGEM
	return 0
