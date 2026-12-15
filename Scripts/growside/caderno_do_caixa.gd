extends RefCounted
class_name CadernoDoCaixa

## Fatia 326: o caderninho carbonado do caixa do mercado que o Dede
## deixou no balcão, comprado no celular por R$230: cada semente
## comprada rende o troquinho do fiado anotado no carbono.

const PRECO_CADERNO := 230
const TROQUINHO_POR_SEMENTE := 9

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_CADERNO):
		return false
	comprada = true
	return true

static func troquinho_fiado() -> int:
	if comprada:
		return TROQUINHO_POR_SEMENTE
	return 0
