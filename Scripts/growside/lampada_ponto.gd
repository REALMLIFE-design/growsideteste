extends RefCounted
class_name LampadaDoPonto

## Fatia 218: a lampada forte que o Levi pendura na tenda do ponto,
## comprada na Loja por R$240: luz acesa de dia e de noite, o fregues
## enxerga o ponto de longe e a fila anda — a venda passiva sai 20%
## mais rapido.

const PRECO_LAMPADA := 240
const FATOR_FILA := 0.8

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_LAMPADA):
		return false
	comprada = true
	return true

static func fator_fila() -> float:
	if comprada:
		return FATOR_FILA
	return 1.0
