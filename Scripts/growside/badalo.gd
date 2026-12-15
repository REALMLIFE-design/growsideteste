extends RefCounted
class_name BadaloGrande

## Fatia 163: o badalo grande, comprado na Loja por R$180: o badalo
## de sino de igreja velha que o sacristão aposenta e troca pelo
## pequeno — com o sino na porta, o badalo faz o barulho de verdade:
## cada venda do ponto vira dupla em 25% das vezes em vez de 15%.

const PRECO_BADALO := 180
const CHANCE_EXTRA := 0.10

static var comprado := false

static func comprar() -> bool:
	if comprado:
		return false
	if not Grana.gastar(PRECO_BADALO):
		return false
	comprado = true
	return true

static func chance_extra() -> float:
	if comprado:
		return CHANCE_EXTRA
	return 0.0
