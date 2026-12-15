extends RefCounted
class_name CaixaDeSomDoSet

## Caixa de som do set: R$480 na Loja do celular. A torre que o Nino
## encosta no balcao do ponto — enquanto a Radio do Nino ta tocando,
## o fregues fica mais tempo, ouve mais brisa e paga 8% mais caro.

const PRECO_CAIXA := 480
const BONUS := 0.08

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_CAIXA):
		return false
	comprada = true
	return true

static func fator() -> float:
	if comprada and RadioDoNino.tocando:
		return 1.0 + BONUS
	return 1.0
