extends RefCounted
class_name CanetaPreta

## Fatia 179: a caneta preta, comprada na Loja por R$180: a caneta
## que assina em cima de assinatura — junto com a apostila da praça,
## o Nino anota a maquina boa da semana: com a apostila lida, o bico
## de cartao clonado paga R$340 em vez de R$300.

const PRECO_CANETA := 180
const PAGAMENTO_EXTRA := 40

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_CANETA):
		return false
	comprada = true
	return true

static func pagamento_extra() -> int:
	if comprada:
		return PAGAMENTO_EXTRA
	return 0
