extends RefCounted
class_name GarrafaDoRecado

## Garrafa do recado: R$200 na Loja do celular. A garrafa lacrada
## que o Dedé enche com o recado de sempre — corre, volta, entrega.
## Com o recado decorado, o bico de laranja paga R$120 em vez de R$90.

const PRECO_GARRAFA := 200
const PAGAMENTO_LARANJA_GARRAFA := 120
const PAGAMENTO_LARANJA_PADRAO := 90

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_GARRAFA):
		return false
	comprada = true
	return true

static func pagamento_laranja() -> int:
	if comprada:
		return PAGAMENTO_LARANJA_GARRAFA
	return PAGAMENTO_LARANJA_PADRAO
