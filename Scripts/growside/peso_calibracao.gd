extends RefCounted
class_name PesoDeCalibracao

## Fatia 250: o peso de calibração de latão, comprado na Loja por
## R$260. Encosta na Balança de Precisão e trava a medida: pacote
## na medida cheia rende confiança — cada venda fechada na esquina
## paga 5% a mais em cima do preço já calibrado.

const PRECO_PESO := 260
const FATOR_PESO := 1.05

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_PESO):
		return false
	comprada = true
	return true

static func fator_peso() -> float:
	if comprada:
		return FATOR_PESO
	return 1.0
