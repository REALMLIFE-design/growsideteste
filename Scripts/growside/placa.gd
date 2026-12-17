extends RefCounted
class_name PlacaDeCobre

## Fatia 134: a placa de cobre enrolada na antena, comprada na Loja
## por R$260: com o sinal limpo, a propaganda da FM Pirata corre a
## cada 30 segundos em vez de 45 — a voz do Nino nao cala.

const PRECO_PLACA := 260
const SEGUNDOS_COM_PLACA := 30.0
const SEGUNDOS_PADRAO := 45.0

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_PLACA):
		return false
	comprada = true
	return true

static func segundos_propaganda() -> float:
	if comprada:
		return SEGUNDOS_COM_PLACA
	return SEGUNDOS_PADRAO
