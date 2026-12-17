extends RefCounted
class_name TamborDoBloco

## Fatia 177: o tambor do bloco, comprado na Loja por R$200: o
## repique que a bateria do bloco empresta na hora da troça —
## venceu a briga com a Maré e o tambor solta o rufar: a quadra
## inteira entra na zoação, e a pressão da Maré cai 15 a mais
## (55 em vez de 40). Tambor abafado não assusta ninguém.

const PRECO_TAMBOR := 200
const PRESSAO_EXTRA := 15.0

static var comprado := false

static func comprar() -> bool:
	if comprado:
		return false
	if not Grana.gastar(PRECO_TAMBOR):
		return false
	comprado = true
	return true

static func pressao_extra() -> float:
	if comprado:
		return PRESSAO_EXTRA
	return 0.0
