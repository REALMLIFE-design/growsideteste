extends RefCounted
class_name SinalDoComendador

## Sinal do Comendador: R$650 na Loja do celular. O rádiozinho codificado
## que o Baiao deu pro Levi — com sinal direto, as encomendas de droga,
## cartao e lavagem chegam 20% mais rapido na mesa do ponto.

const PRECO_SINAL := 650
const ACELERACAO := 0.8

static var comprado := false

static func comprar() -> bool:
	if comprado:
		return false
	if not Grana.gastar(PRECO_SINAL):
		return false
	comprado = true
	return true

static func intervalo(padrao: float) -> float:
	if comprado:
		return padrao * ACELERACAO
	return padrao
