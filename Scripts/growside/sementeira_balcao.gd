extends RefCounted
class_name SementeiraDoBalcao

## Fatia 377: a sementeira de isopor que o Seu Dede deixa atrás do
## balcão do mercado, comprada no celular por R$230: cada semente
## comprada já volta brotadinha e rende o troquinho da brotação.

const PRECO_SEMENTEIRA := 230
const TROQUINHO_BROTACAO := 9

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_SEMENTEIRA):
		return false
	comprada = true
	return true

static func troquinho_brotacao() -> int:
	if comprada:
		return TROQUINHO_BROTACAO
	return 0
