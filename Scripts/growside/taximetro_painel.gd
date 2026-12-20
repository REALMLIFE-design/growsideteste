extends RefCounted
class_name TaximetroDoPainel

## Fatia 376: o taxímetro novo que o Levi prende no painel do taxi,
## comprado no celular por R$270: a corrida sai no preço justo, com
## conta feita na frente do passageiro, e a honestidade dá gorjeta.

const PRECO_TAXIMETRO := 270
const GORJETA_HONESTA := 8

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_TAXIMETRO):
		return false
	comprada = true
	return true

static func conta_honesta() -> int:
	if comprada:
		return GORJETA_HONESTA
	return 0
