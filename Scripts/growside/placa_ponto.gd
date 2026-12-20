extends RefCounted
class_name PlacaDoPonto

## Fatia 214: a placa do ponto, comprada na Loja por R$270: a placa
## de neon pendurada na porta do Smoke Way que o fregues vê da
## quadra — a venda passiva do ponto paga R$3 a mais por venda,
## mesmo com o Levi longe. Placa acesa, ponto vendendo.

const PRECO_PLACA := 270
const PRECO_EXTRA := 3

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_PLACA):
		return false
	comprada = true
	return true

static func preco_extra() -> int:
	if comprada:
		return PRECO_EXTRA
	return 0
