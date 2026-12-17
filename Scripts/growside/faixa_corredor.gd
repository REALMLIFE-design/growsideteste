extends RefCounted
class_name FaixaDoCorredor

## Fatia 201: a faixa do corredor, comprada na Loja por R$220: a
## faixa amarela que marca a passagem na fila do Smoke Way — junto
## com a fita de piso, a fila anda mais rapido ainda: o intervalo
## entre vendas cai mais 0.05. Fila organizada e fila que anda.

const PRECO_FAIXA := 220
const EXTRA_FILA := 0.05

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_FAIXA):
		return false
	comprada = true
	return true

static func desconto_extra() -> float:
	if comprada:
		return EXTRA_FILA
	return 0.0
