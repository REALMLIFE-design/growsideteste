extends RefCounted
class_name FitaDePiso

## Fita de piso do ponto: R$380 na Loja do celular. A fita zebrada
## de mercado no chao do Smoke Way: fila so, sem empurracao. Cliente
## entra, compra e sai — as vendas do ponto aceleram 15% (intervalo
## entre vendas cai pra 85%).

const PRECO_FITA := 380
const FATOR_FILA := 0.85

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_FITA):
		return false
	comprada = true
	return true

static func fator_fila() -> float:
	if comprada:
		return FATOR_FILA - FaixaDoCorredor.desconto_extra()
	return 1.0
