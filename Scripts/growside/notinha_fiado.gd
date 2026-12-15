extends RefCounted
class_name NotinhaDoFiado

## Fatia 365: a notinha carbonada que o Nino preenche à mão pra
## cada fiado, comprada no celular por R$220: quem quita a dívida
## leva a notinha emoldurada e cada pagamento rende o troquinho da notinha.

const PRECO_NOTINHA := 220
const TROQUINHO_POR_PAGAMENTO := 9

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_NOTINHA):
		return false
	comprada = true
	return true

static func papel_carbonado() -> int:
	if comprada:
		return TROQUINHO_POR_PAGAMENTO
	return 0
