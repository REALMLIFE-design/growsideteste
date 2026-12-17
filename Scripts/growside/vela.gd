extends RefCounted
class_name VelaDoAltar

## Vela do altar: R$120 na Loja do celular. A vela de sete dias
## acesa no cantinho do trailer. Enquanto queima, a cidade esquece
## mais rapido: o Calor esfria 25% mais rapido, chuva ou sol.

const PRECO_VELA := 120
const BONUS_ESFRIAMENTO := 0.25

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_VELA):
		return false
	comprada = true
	return true

static func fator_esfriamento() -> float:
	# Fatia 157: com o incenso do sete, a vela esfria 40% em vez de 25%.
	if IncensoDoSete.aceso:
		return 1.0 + BONUS_ESFRIAMENTO + IncensoDoSete.BONUS_INCENSO
	if comprada:
		return 1.0 + BONUS_ESFRIAMENTO
	return 1.0
