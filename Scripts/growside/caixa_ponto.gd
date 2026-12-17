extends RefCounted
class_name CaixinhaDoPonto

## Caixinha do ponto: R$230 na Loja do celular. A caixinha de
## bombom na bancada do ponto: fregues agradecido deixa gorjeta
## em cada venda passiva do balcão (+R$9 por venda).

const PRECO_CAIXA := 230
const GORJETA_POR_VENDA := 9

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_CAIXA):
		return false
	comprada = true
	return true

static func gorjeta() -> int:
	if comprada:
		return GORJETA_POR_VENDA
	return 0
